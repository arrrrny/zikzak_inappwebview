//
//  InAppWebView.swift
//  zikzak_inappwebview
//
//  Created by Lorenzo on 21/10/18.
//

import CryptoKit
import Flutter
import Foundation
import WebKit

/// Maps a stable identifier string into a stable `UUID` for
/// `WKWebsiteDataStore(forIdentifier:)`. Accepts three input shapes so the
/// same Dart field can be fed either a raw UUID string, a stable profile
/// name, or the 64-char SHA-256 hex the forklift caller used to send
/// (derived from a profile dir's canonical path). All three are
/// deterministic — the same identifier always yields the same on-disk
/// store, which is what makes a per-account session survive app relaunch.
/// Mirrors the macOS helper 1:1 to keep the Dart-side contract identical
/// across platforms.
///
/// Shape priority: (a) direct UUID string -> (b) 64-char hex legacy path
/// -> (c) SHA-256 of the UTF-8 bytes (CryptoKit, iOS 13+/macOS 10.15+,
/// well below the iOS 17+/macOS 14+ floor of the persistent-store API
/// itself).
private func persistentUUID(from identifier: String) -> UUID? {
    let trimmed = identifier.trimmingCharacters(in: .whitespacesAndNewlines)
    guard !trimmed.isEmpty else { return nil }

    // (a) Direct UUID string ("550e8400-e29b-41d4-a716-446655440000").
    if let direct = UUID(uuidString: trimmed) {
        return direct
    }

    // (b) Legacy 64-char SHA-256 hex path: take the first 32 hex chars
    // (16 bytes) and treat them as the UUID's raw bytes. Preserves the
    // on-disk store identifier forklift's Cloaked Chrome profiles already
    // use, so existing persistent stores keep reopening after the upgrade.
    let hexSet = CharacterSet(charactersIn: "0123456789abcdefABCDEF")
    let isHex = trimmed.unicodeScalars.allSatisfy { hexSet.contains($0) }
    if isHex, trimmed.count >= 32 {
        let prefix = trimmed.prefix(32)
        var bytes: [UInt8] = []
        bytes.reserveCapacity(16)
        var index = prefix.startIndex
        while index < prefix.endIndex {
            let next = prefix.index(index, offsetBy: 2, limitedBy: prefix.endIndex) ?? prefix.endIndex
            guard let byte = UInt8(String(prefix[index..<next]), radix: 16) else { return nil }
            bytes.append(byte)
            index = next
        }
        guard bytes.count == 16 else { return nil }
        return UUID(uuid: (
            bytes[0], bytes[1], bytes[2], bytes[3], bytes[4], bytes[5], bytes[6], bytes[7],
            bytes[8], bytes[9], bytes[10], bytes[11], bytes[12], bytes[13], bytes[14], bytes[15]
        ))
    }

    // (c) Any other stable string: SHA-256 the UTF-8 bytes and use the
    // first 16 bytes as the UUID's raw bytes. Deterministic, isolated,
    // and survives relaunch — distinct identifiers never collide.
    // CryptoKit ships with the system on iOS 13+/macOS 10.15+, so this
    // branch is always available when the iOS 17+ persistent store path
    // runs.
    if #available(iOS 13.0, *) {
        let digest = SHA256.hash(data: Data(trimmed.utf8))
        let sha = Array(digest)
        return UUID(uuid: (
            sha[0],  sha[1],  sha[2],  sha[3],
            sha[4],  sha[5],  sha[6],  sha[7],
            sha[8],  sha[9],  sha[10], sha[11],
            sha[12], sha[13], sha[14], sha[15]
        ))
    }
    return nil
}

public class InAppWebView: WKWebView, UIScrollViewDelegate, WKUIDelegate,
    WKNavigationDelegate, WKScriptMessageHandler, UIGestureRecognizerDelegate,
    WKDownloadDelegate,
    PullToRefreshDelegate,
    Disposable
{
    static let METHOD_CHANNEL_NAME_PREFIX = "wtf.zikzak/zikzak_inappwebview_"

    var id: Any?  // viewId
    var plugin: SwiftFlutterPlugin?

    // Issue #384: native WebAuthn/passkey bridge (ASAuthorizationController).
    // Created in prepare() behind the passkeyBridgeEnabled arming gate; the
    // injected PasskeysJS shim calls through it on the callHandler channel.
    var passkeyBridge: PasskeyBridge?
    var windowId: Int64?
    var windowCreated = false
    var windowBeforeCreatedCallbacks: [() -> Void] = []
    var inAppBrowserDelegate: InAppBrowserDelegate?
    var channelDelegate: WebViewChannelDelegate?
    var settings: InAppWebViewSettings?
    var pullToRefreshControl: PullToRefreshControl?
    var findInteractionController: FindInteractionController?
    var webMessageChannels: [String: WebMessageChannel] = [:]
    var webMessageListeners: [WebMessageListener] = []
    var currentOriginalUrl: URL?
    var inFullscreen = false
    weak var fullscreenWindow: UIWindow? // Track the window that entered fullscreen
    var preventGestureDelay = false
    /// Readable disposed state so host containers can skip an invalidated
    /// web view instead of re-attaching it (issue #515).
    var isDisposed = false
    /// KVO keypaths THIS instance has registered (via [observe] in
    /// `prepare`). `dispose` removes only registered ones: a teardown that
    /// skips `prepare` (a platform view disposed before its channel ever
    /// attached — the hidden order-agent webview during fast route churn)
    /// used to throw an uncatchable NSRangeException ("Cannot remove an
    /// observer … because it is not registered") and abort the app
    /// (zik_zak device crash 2026-11-20).
    private var registeredKvoKeypaths = Set<String>()

    /// One-shot callback fired on the FIRST terminal navigation event
    /// (`didFinish` or `didFail`). Used by `HeadlessInAppWebViewManager` to
    /// gate `run()` on web-process readiness so a consumer's first real
    /// `loadUrl` is never issued while WKWebView is still booting its content
    /// process (which can silently drop the navigation). `nil` by default —
    /// no effect on regular web views.
    var firstNavigationCompleted: (() -> Void)?

    // MARK: - WebContent readiness gate (first-load race)
    //
    // A navigation issued while the WKWebView WebContent process is still
    // booting is silently dropped (no didStart/didFinish/didFail — the
    // navigation simply never happens). Mirror the macOS InAppWebView's gate:
    // arm via evaluateJavaScript("true") (which WebKit queues until the
    // WebContent process is fully up) and queue any early load until that
    // completes, then flush. Without this, a loadData/loadUrl issued from
    // onWebViewCreated (or the initial load) can be lost and the page never
    // loads.
    private var isWebContentReady = false
    private var pendingFirstLoad: (() -> Void)?


    private static var sslCertificatesMap: [String: SslCertificate] = [:]  // [URL host name : SslCertificate]
    private static var credentialsProposed: [URLCredential] = []

    var lastScrollX: CGFloat = 0
    var lastScrollY: CGFloat = 0

    // Used to manage pauseTimers() and resumeTimers()
    var isPausedTimers = false
    var isPausedTimersCompletionHandler: (() -> Void)?

    var contextMenu: [String: Any]?
    var initialUserScripts: [UserScript] = []

    // https://github.com/mozilla-mobile/firefox-ios/blob/50531a7e9e4d459fb11d4fcb7d4322e08103501f/Client/Frontend/Browser/ContextMenuHelper.swift
    fileprivate var nativeHighlightLongPressRecognizer: UILongPressGestureRecognizer?
    fileprivate var nativeLoupeGesture: UILongPressGestureRecognizer?
    var longPressRecognizer: UILongPressGestureRecognizer!
    var recognizerForDisablingContextMenuOnLinks: UILongPressGestureRecognizer!
    var lastLongPressTouchPoint: CGPoint?

    var panGestureRecognizer: UIPanGestureRecognizer!

    var lastTouchPoint: CGPoint?
    var lastTouchPointTimestamp = Int64(Date().timeIntervalSince1970 * 1000)

    var contextMenuIsShowing = false
    // flag used for the workaround to trigger onCreateContextMenu event as the same on Android
    var onCreateContextMenuEventTriggeredWhenMenuDisabled = false

    var customIMPs: [IMP] = []

    var callAsyncJavaScriptBelowIOS14Results: [String: ((Any?) -> Void)] = [:]

    var oldZoomScale = Float(1.0)

    fileprivate var interceptOnlyAsyncAjaxRequestsPluginScript: PluginScript?

    var isNavigatingWithCustomAction = false

    init(
        id: Any?, plugin: SwiftFlutterPlugin?, frame: CGRect, configuration: WKWebViewConfiguration,
        contextMenu: [String: Any]?, userScripts: [UserScript] = []
    ) {
        super.init(frame: frame, configuration: configuration)
        // Bug #331 belt-and-braces: pin the root clip at construction time,
        // independently of prepare(). prepare() re-asserts it on every
        // on-screen path; this guarantees the root view is clipped from the
        // moment it exists even if a future construction path skips prepare().
        clipsToBounds = true
        self.id = id
        self.plugin = plugin
        if let id = id, let registrar = plugin?.registrar {
            let channel = FlutterMethodChannel(
                name: InAppWebView.METHOD_CHANNEL_NAME_PREFIX + String(describing: id),
                binaryMessenger: registrar.messenger())
            self.channelDelegate = WebViewChannelDelegate(webView: self, channel: channel)
        }
        self.contextMenu = contextMenu
        self.initialUserScripts = userScripts
        uiDelegate = self
        navigationDelegate = self
        scrollView.delegate = self
        longPressRecognizer = UILongPressGestureRecognizer()
        longPressRecognizer.delegate = self
        longPressRecognizer.addTarget(self, action: #selector(longPressGestureDetected))
        recognizerForDisablingContextMenuOnLinks = UILongPressGestureRecognizer()
        recognizerForDisablingContextMenuOnLinks.delegate = self
        recognizerForDisablingContextMenuOnLinks.addTarget(
            self, action: #selector(longPressGestureDetected))
        recognizerForDisablingContextMenuOnLinks?.minimumPressDuration = 0.45
        panGestureRecognizer = UIPanGestureRecognizer()
        panGestureRecognizer.delegate = self
        panGestureRecognizer.addTarget(self, action: #selector(endDraggingDetected))

        // Arm the WebContent readiness gate so any load issued while the
        // WebContent process is still booting is queued until it is ready.
        armWebContentReadinessGate()
    }

    override public var frame: CGRect {
        get {
            return super.frame
        }
        set {
            super.frame = newValue

            self.scrollView.contentInset = .zero
            if #available(iOS 11, *) {
                // Above iOS 11, adjust contentInset to compensate the adjustedContentInset so the sum will
                // always be 0.
                if scrollView.adjustedContentInset != UIEdgeInsets.zero {
                    let insetToAdjust = self.scrollView.adjustedContentInset
                    scrollView.contentInset = UIEdgeInsets(
                        top: -insetToAdjust.top, left: -insetToAdjust.left,
                        bottom: -insetToAdjust.bottom, right: -insetToAdjust.right)
                }
            }
        }
    }

    // Bug #331: this path never runs prepare(), so a storyboard-constructed
    // instance would keep the root view unclipped (the designated initializer
    // and prepare() both pin clipsToBounds = true, but neither runs here).
    // Unreachable today — the plugin constructs InAppWebView programmatically;
    // if this initializer is ever enabled, assert the root clip here too.
    required public init(coder aDecoder: NSCoder) {
        super.init(coder: aDecoder)!
    }

    public func gestureRecognizer(
        _ gestureRecognizer: UIGestureRecognizer,
        shouldRecognizeSimultaneouslyWith otherGestureRecognizer: UIGestureRecognizer
    ) -> Bool {
        return true
    }

    // BVC KVO events for all changes on the webview will call this.
    // It is called frequently during a page load (particularly on progress changes and URL changes).
    // As of iOS 12, WKContentView gesture setup is async, but it has been called by the time
    // the webview is ready to load an URL. After this has happened, we can override the gesture.
    func replaceGestureHandlerIfNeeded() {
        DispatchQueue.main.async {
            if self.gestureRecognizerWithDescriptionFragment("InAppWebView") == nil {
                self.replaceWebViewLongPress()
            }
        }
    }

    private func replaceWebViewLongPress() {
        // WebKit installs gesture handlers async. If `replaceWebViewLongPress` is called after a wkwebview in most cases a small delay is sufficient
        // See also https://bugs.webkit.org/show_bug.cgi?id=193366
        nativeHighlightLongPressRecognizer = gestureRecognizerWithDescriptionFragment(
            "action=_highlightLongPressRecognized:")
        nativeLoupeGesture = gestureRecognizerWithDescriptionFragment("action=loupeGesture:")

        if let nativeLongPressRecognizer = gestureRecognizerWithDescriptionFragment(
            "action=_longPressRecognized:")
        {
            nativeLongPressRecognizer.removeTarget(nil, action: nil)
            nativeLongPressRecognizer.addTarget(
                self, action: #selector(self.longPressGestureDetected))
        }
    }

    private func gestureRecognizerWithDescriptionFragment(_ descriptionFragment: String)
        -> UILongPressGestureRecognizer?
    {
        let result = self.scrollView.subviews.compactMap({ $0.gestureRecognizers }).joined().first(
            where: {
                return (($0 as? UILongPressGestureRecognizer) != nil)
                    && $0.description.contains(descriptionFragment)
            })
        return result as? UILongPressGestureRecognizer
    }

    @objc func longPressGestureDetected(_ sender: UIGestureRecognizer) {
        if sender.state == .cancelled {
            return
        }

        guard sender.state == .began else {
            return
        }

        if sender == recognizerForDisablingContextMenuOnLinks,
            let settings = settings, !settings.disableLongPressContextMenuOnLinks
        {
            return
        }

        if sender == longPressRecognizer {
            // To prevent the tapped link from proceeding with navigation, "cancel" the native WKWebView
            // `_highlightLongPressRecognizer`. This preserves the original behavior as seen here:
            // https://github.com/WebKit/webkit/blob/d591647baf54b4b300ca5501c21a68455429e182/Source/WebKit/UIProcess/ios/WKContentViewInteraction.mm#L1600-L1614
            if let nativeHighlightLongPressRecognizer = nativeHighlightLongPressRecognizer,
                nativeHighlightLongPressRecognizer.isEnabled
            {
                nativeHighlightLongPressRecognizer.isEnabled = false
                nativeHighlightLongPressRecognizer.isEnabled = true
            }
        }

        //Finding actual touch location in webView
        var touchLocation = sender.location(in: self)
        touchLocation.x -= scrollView.contentInset.left
        touchLocation.y -= scrollView.contentInset.top
        touchLocation.x /= scrollView.zoomScale
        touchLocation.y /= scrollView.zoomScale

        lastLongPressTouchPoint = touchLocation

        evaluateJavaScript(
            "window.\(JAVASCRIPT_BRIDGE_NAME)._findElementsAtPoint(\(touchLocation.x),\(touchLocation.y))",
            completionHandler: { (value, error) in
                if error != nil {
                    print(
                        "Long press gesture recognizer error: \(error?.localizedDescription ?? "")")
                } else if let value = value as? [String: Any?] {
                    let hitTestResult = HitTestResult.fromMap(map: value)!
                    self.nativeLoupeGesture = self.gestureRecognizerWithDescriptionFragment(
                        "action=loupeGesture:")

                    if sender == self.recognizerForDisablingContextMenuOnLinks,
                        hitTestResult.type.rawValue > HitTestResultType.unknownType.rawValue,
                        hitTestResult.type.rawValue < HitTestResultType.editTextType.rawValue
                    {
                        self.nativeLoupeGesture?.isEnabled = false
                        self.nativeLoupeGesture?.isEnabled = true
                    } else {
                        self.channelDelegate?.onLongPressHitTestResult(hitTestResult: hitTestResult)
                    }
                } else if sender == self.longPressRecognizer {
                    self.channelDelegate?.onLongPressHitTestResult(
                        hitTestResult: HitTestResult(type: .unknownType, extra: nil))
                }
            })
    }

    public override func hitTest(_ point: CGPoint, with event: UIEvent?) -> UIView? {
        lastTouchPoint = point
        lastTouchPointTimestamp = Int64(Date().timeIntervalSince1970 * 1000)
        SharedLastTouchPointTimestamp[self] = lastTouchPointTimestamp

        // re-build context menu items for the current webview
        UIMenuController.shared.menuItems = []
        if let menu = self.contextMenu {
            if let menuItems = menu["menuItems"] as? [[String: Any]] {
                for menuItem in menuItems {
                    let id = menuItem["id"]!
                    let title = menuItem["title"] as! String
                    let targetMethodName =
                        "onContextMenuActionItemClicked-" + String(self.hash) + "-"
                        + (id is Int64 ? String(id as! Int64) : id as! String)
                    if !self.responds(to: Selector(targetMethodName)) {
                        let customAction: () -> Void = {
                            self.channelDelegate?.onContextMenuActionItemClicked(
                                id: id, title: title)
                            if #available(iOS 16.0, *) {
                                if #unavailable(iOS 16.4) {
                                    self.onHideContextMenu()
                                }
                            }
                        }
                        let castedCustomAction: AnyObject = unsafeBitCast(
                            customAction as @convention(block) () -> Void, to: AnyObject.self)
                        let swizzledImplementation = imp_implementationWithBlock(castedCustomAction)
                        class_addMethod(
                            InAppWebView.self, Selector(targetMethodName), swizzledImplementation,
                            nil)
                        self.customIMPs.append(swizzledImplementation)
                    }
                    let item = UIMenuItem(title: title, action: Selector(targetMethodName))
                    UIMenuController.shared.menuItems!.append(item)
                }
            }
        }

        // https://github.com/arrrrny/zikzak_inappwebview/pull/1665
        if preventGestureDelay, let gestures = superview?.superview?.gestureRecognizers {
            for gesture in gestures {
                if NSStringFromClass(type(of: gesture)) == "DelayingGestureRecognizer" {
                    gesture.isEnabled = false
                }
            }
        }

        return super.hitTest(point, with: event)
    }

    public override func buildMenu(with builder: UIMenuBuilder) {
        if #available(iOS 16.0, *) {
            if let menu = contextMenu {
                let contextMenuSettings = ContextMenuSettings()
                if let contextMenuSettingsMap = menu["settings"] as? [String: Any?] {
                    let _ = contextMenuSettings.parse(settings: contextMenuSettingsMap)
                    if contextMenuSettings.hideDefaultSystemContextMenuItems {
                        builder.remove(menu: .lookup)
                    }
                }
            }

            if #unavailable(iOS 16.4), settings?.disableContextMenu == false {
                contextMenuIsShowing = false
                DispatchQueue.main.asyncAfter(deadline: .now() + 0.25) {
                    self.onCreateContextMenu()
                }
            }
        }
        super.buildMenu(with: builder)
    }

    @available(iOS 16.4, *)
    public func webView(
        _ webView: WKWebView,
        willPresentEditMenuWithAnimator animator: UIEditMenuInteractionAnimating
    ) {
        onCreateContextMenu()
    }

    @available(iOS 16.4, *)
    public func webView(
        _ webView: WKWebView,
        willDismissEditMenuWithAnimator animator: UIEditMenuInteractionAnimating
    ) {
        onHideContextMenu()
    }

    public override func canPerformAction(_ action: Selector, withSender sender: Any?) -> Bool {
        var needCheck = sender is UIMenuElement || sender is UIMenuController

        if needCheck {
            if settings?.disableContextMenu == true {
                if !onCreateContextMenuEventTriggeredWhenMenuDisabled {
                    // workaround to trigger onCreateContextMenu event as the same on Android
                    onCreateContextMenu()
                    onCreateContextMenuEventTriggeredWhenMenuDisabled = true
                    DispatchQueue.main.asyncAfter(deadline: .now() + 0.5) {
                        self.onCreateContextMenuEventTriggeredWhenMenuDisabled = false
                    }
                }
                return false
            }

            if let menu = contextMenu {
                let contextMenuSettings = ContextMenuSettings()
                if let contextMenuSettingsMap = menu["settings"] as? [String: Any?] {
                    let _ = contextMenuSettings.parse(settings: contextMenuSettingsMap)
                    if !action.description.starts(with: "onContextMenuActionItemClicked-")
                        && contextMenuSettings.hideDefaultSystemContextMenuItems
                    {
                        return false
                    }
                }
            }

            if contextMenuIsShowing,
                !action.description.starts(with: "onContextMenuActionItemClicked-")
            {
                let id = action.description.compactMap({ $0.asciiValue?.description }).joined()
                channelDelegate?.onContextMenuActionItemClicked(id: id, title: action.description)
                if #available(iOS 16.0, *) {
                    if #unavailable(iOS 16.4) {
                        onHideContextMenu()
                    }
                }
            }
        }
        return super.canPerformAction(action, withSender: sender)
    }

    // For some reasons, using the scrollViewDidEndDragging event, in some rare cases, could block
    // the scroll gesture
    @objc func endDraggingDetected() {
        // detect end dragging
        if panGestureRecognizer.state == .ended {
            // fix for pull-to-refresh jittering when the touch drag event is held
            if let pullToRefreshControl = pullToRefreshControl,
                pullToRefreshControl.shouldCallOnRefresh
            {
                pullToRefreshControl.onRefresh()
            }
        }
    }

    /// Registers one KVO observation and remembers it for [unobserve].
    /// Every KVO add/remove in this class MUST go through this pair so a
    /// dispose without a prepare can never remove an unregistered observer
    /// (NSRangeException → abort; see the property note above).
    private func observe(
        _ target: NSObject, forKeyPath keyPath: String,
        options: NSKeyValueObservingOptions
    ) {
        target.addObserver(self, forKeyPath: keyPath, options: options, context: nil)
        registeredKvoKeypaths.insert(keyPath)
    }

    /// Idempotent counterpart of [observe]: removes the observation only
    /// when this instance actually registered it.
    private func unobserve(_ target: NSObject, forKeyPath keyPath: String) {
        guard registeredKvoKeypaths.remove(keyPath) != nil else { return }
        target.removeObserver(self, forKeyPath: keyPath)
    }

    public func prepare() {
        scrollView.addGestureRecognizer(self.longPressRecognizer)
        scrollView.addGestureRecognizer(self.recognizerForDisablingContextMenuOnLinks)
        scrollView.addGestureRecognizer(self.panGestureRecognizer)
        observe(
            scrollView, forKeyPath: #keyPath(UIScrollView.contentOffset),
            options: [.new, .old])
        observe(
            scrollView, forKeyPath: #keyPath(UIScrollView.zoomScale),
            options: [.new, .old])
        observe(
            scrollView, forKeyPath: #keyPath(UIScrollView.contentSize),
            options: [.new, .old])

        observe(
            self,
            forKeyPath: #keyPath(WKWebView.estimatedProgress),
            options: .new)

        observe(
            self,
            forKeyPath: #keyPath(WKWebView.url),
            options: [.new, .old])

        observe(
            self,
            forKeyPath: #keyPath(WKWebView.title),
            options: [.new, .old])

        if #available(iOS 15.0, *) {
            observe(
                self,
                forKeyPath: #keyPath(WKWebView.cameraCaptureState),
                options: [.new, .old])

            observe(
                self,
                forKeyPath: #keyPath(WKWebView.microphoneCaptureState),
                options: [.new, .old])
        }

        if #unavailable(iOS 16.0) {
            NotificationCenter.default.addObserver(
                self,
                selector: #selector(onCreateContextMenu),
                name: UIMenuController.willShowMenuNotification,
                object: nil)

            NotificationCenter.default.addObserver(
                self,
                selector: #selector(onHideContextMenu),
                name: UIMenuController.didHideMenuNotification,
                object: nil)
        }

        // Issue #395: KVO observer for fullscreenState on iOS 16.0+. As of
        // iOS 26, KVO for fullscreenState doesn't reliably fire, so the
        // UIWindow visibility notifications below serve as the primary
        // fullscreen detection mechanism — including iframe-based video
        // fullscreen like YouTube. They are not dead code; do not remove.
        if #available(iOS 16.0, *) {
            observe(self,
                forKeyPath: #keyPath(WKWebView.fullscreenState),
                options: [.new, .old])
        }

        // listen for videos playing in fullscreen
        NotificationCenter.default.addObserver(
            self,
            selector: #selector(onEnterFullscreen(_:)),
            name: UIWindow.didBecomeVisibleNotification,
            object: nil)

        // listen for videos stopping to play in fullscreen
        NotificationCenter.default.addObserver(
            self,
            selector: #selector(onExitFullscreen(_:)),
            name: UIWindow.didBecomeHiddenNotification,
            object: nil)

        // Bug #331: the WKWebView is the native layer of a Flutter platform
        // view and must never paint outside the bounds Flutter allocates for
        // it. UIView.clipsToBounds defaults to NO and WebKit does not
        // guarantee clipping on the root view either; on Flutter 3.47.x TLHC
        // compositing a mis-clipped native layer paints over sibling Flutter
        // content (the reported "rendering layer confusion").
        clipsToBounds = true

        if let settings = settings {
            if settings.transparentBackground {
                isOpaque = false
                backgroundColor = UIColor.clear
                scrollView.backgroundColor = UIColor.clear
            }

            // prevent webView from bouncing
            if settings.disallowOverScroll {
                if responds(to: #selector(getter: scrollView)) {
                    scrollView.bounces = false
                } else {
                    for subview: UIView in subviews {
                        if subview is UIScrollView {
                            (subview as! UIScrollView).bounces = false
                        }
                    }
                }
            }

            if #available(iOS 11.0, *) {
                accessibilityIgnoresInvertColors = settings.accessibilityIgnoresInvertColors
                scrollView.contentInsetAdjustmentBehavior =
                    UIScrollView.ContentInsetAdjustmentBehavior.init(
                        rawValue: settings.contentInsetAdjustmentBehavior)!
            }

            allowsBackForwardNavigationGestures = settings.allowsBackForwardNavigationGestures
            if #available(iOS 9.0, *) {
                allowsLinkPreview = settings.allowsLinkPreview
                if !settings.userAgent.isEmpty {
                    customUserAgent = settings.userAgent
                }
            }

            if #available(iOS 13.0, *) {
                scrollView.automaticallyAdjustsScrollIndicatorInsets =
                    settings.automaticallyAdjustsScrollIndicatorInsets
            }

            scrollView.showsVerticalScrollIndicator = !settings.disableVerticalScroll
            scrollView.showsHorizontalScrollIndicator = !settings.disableHorizontalScroll
            scrollView.showsVerticalScrollIndicator = settings.verticalScrollBarEnabled
            scrollView.showsHorizontalScrollIndicator = settings.horizontalScrollBarEnabled
            scrollView.isScrollEnabled =
                !(settings.disableVerticalScroll && settings.disableHorizontalScroll)
            scrollView.isDirectionalLockEnabled = settings.isDirectionalLockEnabled

            scrollView.decelerationRate = Util.getDecelerationRate(type: settings.decelerationRate)
            scrollView.alwaysBounceVertical = settings.alwaysBounceVertical
            scrollView.alwaysBounceHorizontal = settings.alwaysBounceHorizontal
            if #available(iOS 17.4, *) {
                if let bouncesHorizontally = settings.bouncesHorizontally {
                    scrollView.bouncesHorizontally = bouncesHorizontally
                }
                if let bouncesVertically = settings.bouncesVertically {
                    scrollView.bouncesVertically = bouncesVertically
                }
            }
            scrollView.scrollsToTop = settings.scrollsToTop
            scrollView.isPagingEnabled = settings.isPagingEnabled

            // Configure zoom settings in correct order for proper functionality
            // 1. Enable multitouch for pinch-to-zoom gesture
            scrollView.isMultipleTouchEnabled = settings.supportZoom
            // 2. Set zoom scale limits
            scrollView.minimumZoomScale = CGFloat(settings.minimumZoomScale)
            scrollView.maximumZoomScale = CGFloat(settings.maximumZoomScale)
            // 3. Zoom is enabled when maximumZoomScale > minimumZoomScale
            scrollView.bouncesZoom = settings.supportZoom

            if #available(iOS 14.0, *) {
                mediaType = settings.mediaType
                pageZoom = CGFloat(settings.pageZoom)
            }

            if #available(iOS 15.0, *) {
                if let underPageBackgroundColor = settings.underPageBackgroundColor,
                    !underPageBackgroundColor.isEmpty
                {
                    self.underPageBackgroundColor = UIColor(hexString: underPageBackgroundColor)
                }
            }

            if #available(iOS 15.5, *) {
                if let minViewportInset = settings.minimumViewportInset,
                    let maxViewportInset = settings.maximumViewportInset
                {
                    setMinimumViewportInset(
                        minViewportInset, maximumViewportInset: maxViewportInset)
                }
            }

            if #available(iOS 16.0, *) {
                isFindInteractionEnabled = settings.isFindInteractionEnabled
            }

            if #available(iOS 16.4, *) {
                isInspectable = settings.isInspectable
            }

            if settings.clearCache {
                clearCache()
            }
        }

        // Issue #384 B2: arm the native passkey bridge unless the consumer
        // opted out (passkeyBridgeEnabled) or explicitly requested
        // webAuthenticationSupport NONE. The iOS native default is 0 (NONE)
        // — see the honest read-back of issue #352 — so only an EXPLICITLY
        // requested NONE disarms (webAuthenticationSupportExplicitlyRequested);
        // the unset default keeps the bridge armed. Created BEFORE the
        // windowId early-return below: window.open children share the
        // opener's userContentController and their bridge is resolved via
        // _windowId in the callHandler interception.
        let passkeysArmed = (settings?.passkeyBridgeEnabled ?? true)
            && (settings?.webAuthenticationSupportExplicitlyRequested != true
                || settings?.webAuthenticationSupport != 0)
        if passkeysArmed {
            self.passkeyBridge = PasskeyBridge(webView: self)
        }

        prepareAndAddUserScripts()

        if windowId != nil {
            // The new created window webview has the same WKWebViewConfiguration variable reference.
            // So, we cannot set another WKWebViewConfiguration for it unfortunately!
            // This is a limitation of the official WebKit API.
            return
        }

        configuration.preferences = WKPreferences()
        if let settings = settings {
            if #available(iOS 9.0, *) {
                configuration.allowsAirPlayForMediaPlayback = settings.allowsAirPlayForMediaPlayback
                configuration.allowsPictureInPictureMediaPlayback =
                    settings.allowsPictureInPictureMediaPlayback
            }

            configuration.preferences.javaScriptCanOpenWindowsAutomatically =
                settings.javaScriptCanOpenWindowsAutomatically
            configuration.preferences.minimumFontSize = CGFloat(settings.minimumFontSize)

            if #available(iOS 13.0, *) {
                configuration.preferences.isFraudulentWebsiteWarningEnabled =
                    settings.isFraudulentWebsiteWarningEnabled
                configuration.defaultWebpagePreferences.preferredContentMode =
                    WKWebpagePreferences.ContentMode(rawValue: settings.preferredContentMode)!
            }

            configuration.preferences.javaScriptEnabled = settings.javaScriptEnabled
            if #available(iOS 14.0, *) {
                configuration.defaultWebpagePreferences.allowsContentJavaScript =
                    settings.javaScriptEnabled
            }

            if #available(iOS 15.0, *) {
                configuration.preferences.isTextInteractionEnabled =
                    settings.isTextInteractionEnabled
            }
            if #available(iOS 15.4, *) {
                configuration.preferences.isSiteSpecificQuirksModeEnabled =
                    settings.isSiteSpecificQuirksModeEnabled
                configuration.preferences.isElementFullscreenEnabled =
                    settings.isElementFullscreenEnabled
            }
            if #available(iOS 16.4, *) {
                configuration.preferences.shouldPrintBackgrounds = settings.shouldPrintBackgrounds
            }
        }
    }

    public func prepareAndAddUserScripts() {
        if windowId != nil {
            // The new created window webview has the same WKWebViewConfiguration variable reference.
            // So, we cannot set another WKWebViewConfiguration for it unfortunately!
            // This is a limitation of the official WebKit API.
            return
        }
        configuration.userContentController = WKUserContentController()
        configuration.userContentController.initialize()

        if let applePayAPIEnabled = settings?.applePayAPIEnabled, applePayAPIEnabled {
            return
        }

        configuration.userContentController.addPluginScript(PROMISE_POLYFILL_JS_PLUGIN_SCRIPT)
        configuration.userContentController.addPluginScript(JAVASCRIPT_BRIDGE_JS_PLUGIN_SCRIPT)
        // Issue #384: WebAuthn/passkey shim, injected in every frame at
        // document start right after the JS bridge it calls through — but
        // only when the bridge is armed (the same passkeyBridgeEnabled /
        // webAuthenticationSupport gate that created it in prepare()).
        // windowId children returned above and inherit the opener's
        // userContentController, so they ride the opener's shim.
        if passkeyBridge != nil {
            configuration.userContentController.addPluginScript(PASSKEYS_JS_PLUGIN_SCRIPT)
        }
        if settings?.consoleLogEnabled ?? true {
            configuration.userContentController.addPluginScript(CONSOLE_LOG_JS_PLUGIN_SCRIPT)
        }
        configuration.userContentController.addPluginScript(PRINT_JS_PLUGIN_SCRIPT)
        configuration.userContentController.addPluginScript(ON_WINDOW_BLUR_EVENT_JS_PLUGIN_SCRIPT)
        configuration.userContentController.addPluginScript(ON_WINDOW_FOCUS_EVENT_JS_PLUGIN_SCRIPT)
        configuration.userContentController.addPluginScript(FIND_ELEMENTS_AT_POINT_JS_PLUGIN_SCRIPT)
        configuration.userContentController.addPluginScript(
            LAST_TOUCHED_ANCHOR_OR_IMAGE_JS_PLUGIN_SCRIPT)
        configuration.userContentController.addPluginScript(FIND_TEXT_HIGHLIGHT_JS_PLUGIN_SCRIPT)
        configuration.userContentController.addPluginScript(
            ORIGINAL_VIEWPORT_METATAG_CONTENT_JS_PLUGIN_SCRIPT)
        if let settings = settings {
            interceptOnlyAsyncAjaxRequestsPluginScript =
                createInterceptOnlyAsyncAjaxRequestsPluginScript(
                    onlyAsync: settings.interceptOnlyAsyncAjaxRequests)
            if settings.useShouldInterceptAjaxRequest {
                if let interceptOnlyAsyncAjaxRequestsPluginScript =
                    interceptOnlyAsyncAjaxRequestsPluginScript
                {
                    configuration.userContentController.addPluginScript(
                        interceptOnlyAsyncAjaxRequestsPluginScript)
                }
                configuration.userContentController.addPluginScript(
                    INTERCEPT_AJAX_REQUEST_JS_PLUGIN_SCRIPT)
            }
            if settings.useShouldInterceptFetchRequest {
                configuration.userContentController.addPluginScript(
                    INTERCEPT_FETCH_REQUEST_JS_PLUGIN_SCRIPT)
            }
            if settings.useOnLoadResource {
                configuration.userContentController.addPluginScript(
                    ON_LOAD_RESOURCE_JS_PLUGIN_SCRIPT)
            }
            if !settings.supportZoom {
                configuration.userContentController.addPluginScript(
                    NOT_SUPPORT_ZOOM_JS_PLUGIN_SCRIPT)
            } else if settings.enableViewportScale {
                configuration.userContentController.addPluginScript(
                    ENABLE_VIEWPORT_SCALE_JS_PLUGIN_SCRIPT)
            }
        }
        configuration.userContentController.removeScriptMessageHandler(
            forName: "onCallAsyncJavaScriptResultBelowIOS14Received")
        configuration.userContentController.add(
            self, name: "onCallAsyncJavaScriptResultBelowIOS14Received")
        configuration.userContentController.removeScriptMessageHandler(
            forName: "onWebMessagePortMessageReceived")
        configuration.userContentController.add(self, name: "onWebMessagePortMessageReceived")
        configuration.userContentController.removeScriptMessageHandler(
            forName: "onWebMessageListenerPostMessageReceived")
        configuration.userContentController.add(
            self, name: "onWebMessageListenerPostMessageReceived")
        configuration.userContentController.addUserOnlyScripts(initialUserScripts)
        configuration.userContentController.sync(scriptMessageHandler: self)
    }

    public static func preWKWebViewConfiguration(settings: InAppWebViewSettings?)
        -> WKWebViewConfiguration
    {
        let configuration = WKWebViewConfiguration()

        configuration.processPool = WKProcessPoolManager.sharedProcessPool

        if let settings = settings {
            configuration.allowsInlineMediaPlayback = settings.allowsInlineMediaPlayback
            configuration.suppressesIncrementalRendering = settings.suppressesIncrementalRendering
            configuration.selectionGranularity = WKSelectionGranularity.init(
                rawValue: settings.selectionGranularity)!

            if settings.allowUniversalAccessFromFileURLs {
                configuration.setValue(
                    settings.allowUniversalAccessFromFileURLs,
                    forKey: "allowUniversalAccessFromFileURLs")
            }

            if settings.allowFileAccessFromFileURLs {
                configuration.preferences.setValue(
                    settings.allowFileAccessFromFileURLs, forKey: "allowFileAccessFromFileURLs")
            }

            var dataStoreWasSelected = false
            if #available(iOS 9.0, *) {
                // Per-instance persistent, isolated WKWebsiteDataStore
                // (iOS 17+/macOS 14+). Same persistentStoreIdentifier
                // reopens the same on-disk store across launches; distinct
                // identifiers yield fully isolated cookies/localStorage/
                // cache. Mutually exclusive with `incognito` — incognito
                // is non-persistent (wiped on tear-down) and takes
                // precedence. Below iOS 17 the persistent path is
                // unavailable, so we fall through to the shared `.default()`
                // store (existing behavior). Must be applied here, on the
                // configuration BEFORE the WKWebView is created —
                // websiteDataStore is immutable post-init, so a later
                // `setSettings` cannot change it (see issue #253
                // acceptance criteria).
                if settings.incognito {
                    configuration.websiteDataStore = WKWebsiteDataStore.nonPersistent()
                    dataStoreWasSelected = true
                } else if #available(iOS 17.0, *),
                   let id = settings.persistentStoreIdentifier, !id.isEmpty,
                   let uuid = persistentUUID(from: id) {
                    let store = WKWebsiteDataStore(forIdentifier: uuid)
                    // Apply the per-profile proxy (if any) to this custom
                    // data store — the Dart ProxyController sets the
                    // registry entry, but WebViews with a persistent
                    // identifier use a custom store that misses the
                    // proxy otherwise (issue #410, mirrors macOS).
                    ProxyManager.applyProxy(forIdentifier: id, to: store)
                    configuration.websiteDataStore = store
                    dataStoreWasSelected = true
                } else if settings.cacheEnabled {
                    configuration.websiteDataStore = WKWebsiteDataStore.default()
                    dataStoreWasSelected = true
                }
                if !settings.applicationNameForUserAgent.isEmpty {
                    if let applicationNameForUserAgent = configuration.applicationNameForUserAgent {
                        configuration.applicationNameForUserAgent =
                            applicationNameForUserAgent + " " + settings.applicationNameForUserAgent
                    }
                }
            }

            if #available(iOS 10.0, *) {
                configuration.ignoresViewportScaleLimits = settings.ignoresViewportScaleLimits

                var dataDetectorTypes = WKDataDetectorTypes.init(rawValue: 0)
                for type in settings.dataDetectorTypes {
                    let dataDetectorType = Util.getDataDetectorType(type: type)
                    dataDetectorTypes = WKDataDetectorTypes(
                        rawValue: dataDetectorTypes.rawValue | dataDetectorType.rawValue)
                }
                configuration.dataDetectorTypes = dataDetectorTypes

                configuration.mediaTypesRequiringUserActionForPlayback =
                    settings.mediaPlaybackRequiresUserGesture ? .all : []
            } else {
                // Fallback on earlier versions
                configuration.mediaPlaybackRequiresUserAction =
                    settings.mediaPlaybackRequiresUserGesture
            }

            if #available(iOS 11.0, *) {
                for scheme in settings.resourceCustomSchemes {
                    configuration.setURLSchemeHandler(CustomSchemeHandler(), forURLScheme: scheme)
                }
                if settings.sharedCookiesEnabled {
                    // More info to sending cookies with WKWebView
                    // https://stackoverflow.com/questions/26573137/can-i-set-the-cookies-to-be-used-by-a-wkwebview/26577303#26577303
                    // Set Cookies in iOS 11 and above, initialize websiteDataStore before setting cookies
                    // See also https://forums.developer.apple.com/thread/97194
                    // check if websiteDataStore has not been initialized before
                    let hasValidPersistentId = settings.persistentStoreIdentifier.map {
                        persistentUUID(from: $0) != nil
                    } ?? false
                    // A persistent store can only be honored on iOS 17+ (the
                    // `forIdentifier:` selector is unavailable below it). On
                    // older iOS, `hasValidPersistentId` is meaningless for the
                    // data store, so skip the short-circuit and fall through to
                    // the master behavior (nonPersistent) when cacheEnabled is
                    // false — otherwise per-account isolation is silently lost.
                    // NOTE: `#available` may only be the direct condition of an
                    // `if`/`guard`/`while`, so the original boolean-folded form
                    // (`!hasValidPersistentId || !#available(iOS 17.0, *)`,
                    // issue #316) is expressed here as nested conditionals with
                    // an identical truth table.
                    if !dataStoreWasSelected {
                        if #available(iOS 17.0, *) {
                            if !hasValidPersistentId {
                                configuration.websiteDataStore =
                                    WKWebsiteDataStore.nonPersistent()
                            }
                        } else {
                            configuration.websiteDataStore =
                                WKWebsiteDataStore.nonPersistent()
                        }
                    }
                    for cookie in HTTPCookieStorage.shared.cookies ?? [] {
                        configuration.websiteDataStore.httpCookieStore.setCookie(
                            cookie, completionHandler: nil)
                    }
                }
            }

            if #available(iOS 14.0, *) {
                configuration.limitsNavigationsToAppBoundDomains =
                    settings.limitsNavigationsToAppBoundDomains
            }

            if #available(iOS 15.0, *) {
                configuration.upgradeKnownHostsToHTTPS = settings.upgradeKnownHostsToHTTPS
            }

            // Neither WebAuthn level has an iOS surface to apply to: no iOS
            // version exposes a webAuthenticationSupport key on WKWebView /
            // WKWebViewConfiguration — the symbol is absent from every WebKit
            // header, and the runtime guard below (responds(to:)) is false on
            // the iOS 26.3 simulator runtime — so the KVC write never runs and
            // FOR_APP is inert as well as FOR_BROWSER. Passkey ceremonies are
            // gated by the host app's webcredentials Associated Domains entry
            // plus apple-app-site-association, not by this setting. Report the
            // request instead of dropping it silently, matching Android's
            // behavior when a level cannot be applied
            // (InAppWebView.java:762-770). Deliberately outside the iOS 16.4
            // availability block below: the value is unsupported on every iOS
            // version, so an older OS must report it too.
            if settings.webAuthenticationSupport == 2 {  // FOR_BROWSER
                print(
                    "webAuthenticationSupport=FOR_BROWSER was requested but iOS does not expose it (WKWebView has no webAuthenticationSupport); the value was not applied. Passkey ceremonies on iOS are gated by the host app's webcredentials Associated Domains entry plus apple-app-site-association."
                )
            }

            if #available(iOS 16.4, *) {
                if settings.webAuthenticationSupport == 1 {  // FOR_APP
                    // Use KVC to avoid compile-time availability issues with older SDKs
                    let selector = Selector(("webAuthenticationSupport"))
                    if configuration.responds(to: selector),
                        let webAuthSupport = configuration.perform(selector)?.takeUnretainedValue()
                            as? NSObject
                    {
                        // Guard the inner key as well: setValue(_:forKey:) raises an
                        // uncatchable NSUnknownKeyException when the key is missing,
                        // which would crash the app on an unexpected SDK state.
                        if webAuthSupport.responds(to: Selector(("boundKeychainForPasskeys"))) {
                            webAuthSupport.setValue(true, forKey: "boundKeychainForPasskeys")
                        }
                    } else {
                        // FOR_APP is inert wherever WebKit exposes no such key,
                        // which is every current iOS — the KVC write above never
                        // runs. Surface it instead of dropping it silently, so a
                        // caller can tell an inert setting from an unset one
                        // (issue #352).
                        print(
                            "webAuthenticationSupport=FOR_APP was requested but this iOS version's WebKit does not expose WKWebViewConfiguration.webAuthenticationSupport; the value was not applied."
                        )
                    }
                }
            } else if settings.webAuthenticationSupport == 1 {  // FOR_APP
                // iOS 16.3 and older sit below the availability gate, so the
                // else inside it never runs there — without this arm a
                // requested FOR_APP is still dropped without a word
                // (issue #352).
                print(
                    "webAuthenticationSupport=FOR_APP was requested but iOS 16.3 or older does not expose WKWebViewConfiguration.webAuthenticationSupport; the value was not applied."
                )
            }
        }

        return configuration
    }

    @objc func onCreateContextMenu() {
        let mapSorted = SharedLastTouchPointTimestamp.sorted { $0.value > $1.value }
        if mapSorted.first?.key != self {
            return
        }

        contextMenuIsShowing = true

        let hitTestResult = HitTestResult(type: .unknownType, extra: nil)

        if let lastLongPressTouhLocation = lastLongPressTouchPoint {
            if configuration.preferences.javaScriptEnabled {
                self.evaluateJavaScript(
                    "window.\(JAVASCRIPT_BRIDGE_NAME)._findElementsAtPoint(\(lastLongPressTouhLocation.x),\(lastLongPressTouhLocation.y))",
                    completionHandler: { (value, error) in
                        if error != nil {
                            print(
                                "Long press gesture recognizer error: \(error?.localizedDescription ?? "")"
                            )
                        } else if let value = value as? [String: Any?] {
                            self.channelDelegate?.onCreateContextMenu(
                                hitTestResult: HitTestResult.fromMap(map: value) ?? hitTestResult)
                        } else {
                            self.channelDelegate?.onCreateContextMenu(hitTestResult: hitTestResult)
                        }
                    })
            } else {
                channelDelegate?.onCreateContextMenu(hitTestResult: hitTestResult)
            }
        } else {
            channelDelegate?.onCreateContextMenu(hitTestResult: hitTestResult)
        }
    }

    @objc func onHideContextMenu() {
        if contextMenuIsShowing == false {
            return
        }
        contextMenuIsShowing = false
        channelDelegate?.onHideContextMenu()
    }

    override public func observeValue(
        forKeyPath keyPath: String?, of object: Any?,
        change: [NSKeyValueChangeKey: Any]?, context: UnsafeMutableRawPointer?
    ) {
        guard !isDisposed else { return }

        if keyPath == #keyPath(WKWebView.estimatedProgress) {
            initializeWindowIdJS()
            let progress = Int(estimatedProgress * 100)
            channelDelegate?.onProgressChanged(progress: progress)
            inAppBrowserDelegate?.didChangeProgress(progress: estimatedProgress)
        } else if keyPath == #keyPath(WKWebView.url) && change?[.newKey] is URL {
            initializeWindowIdJS()
            let newUrl = change?[NSKeyValueChangeKey.newKey] as? URL
            channelDelegate?.onUpdateVisitedHistory(url: newUrl?.absoluteString, isReload: nil)
            inAppBrowserDelegate?.didUpdateVisitedHistory(url: newUrl)
        } else if keyPath == #keyPath(WKWebView.title) && change?[.newKey] is String {
            let newTitle = change?[.newKey] as? String
            channelDelegate?.onTitleChanged(title: newTitle)
            inAppBrowserDelegate?.didChangeTitle(title: newTitle)
        } else if keyPath == #keyPath(UIScrollView.contentOffset) {
            let newContentOffset = change?[.newKey] as? CGPoint
            let oldContentOffset = change?[.oldKey] as? CGPoint
            let startedByUser = scrollView.isDragging || scrollView.isDecelerating
            if newContentOffset != oldContentOffset {
                DispatchQueue.main.async {
                    self.onScrollChanged(
                        startedByUser: startedByUser, oldContentOffset: oldContentOffset)
                }
            }
        } else if keyPath == #keyPath(UIScrollView.contentSize) {
            if let newContentSize = change?[.newKey] as? CGSize,
                let oldContentSize = change?[.oldKey] as? CGSize,
                newContentSize != oldContentSize
            {
                DispatchQueue.main.async {
                    self.onContentSizeChanged(oldContentSize: oldContentSize)
                }
            }
        } else if #available(iOS 15.0, *) {
            if keyPath == #keyPath(WKWebView.cameraCaptureState)
                || keyPath == #keyPath(WKWebView.microphoneCaptureState)
            {
                var oldState: WKMediaCaptureState? = nil
                if let oldValue = change?[.oldKey] as? Int {
                    oldState = WKMediaCaptureState.init(rawValue: oldValue)
                }
                var newState: WKMediaCaptureState? = nil
                if let newValue = change?[.newKey] as? Int {
                    newState = WKMediaCaptureState.init(rawValue: newValue)
                }
                if oldState != newState {
                    if keyPath == #keyPath(WKWebView.cameraCaptureState) {
                        channelDelegate?.onCameraCaptureStateChanged(
                            oldState: oldState, newState: newState)
                    } else {
                        channelDelegate?.onMicrophoneCaptureStateChanged(
                            oldState: oldState, newState: newState)
                    }
                }
            }
        }
        // Issue #395: fullscreenState KVO on iOS 16+ — a direct enter/exit
        // path that can miss fires on some iOS versions (notably iOS 26),
        // guarded with inFullscreen so it cannot double-fire with the
        // primary UIWindow notification path below.
        if #available(iOS 16.0, *) {
            if keyPath == #keyPath(WKWebView.fullscreenState) {
                if fullscreenState == .enteringFullscreen && !inFullscreen {
                    channelDelegate?.onEnterFullscreen()
                    inFullscreen = true
                } else if fullscreenState == .exitingFullscreen && inFullscreen {
                    fullscreenWindow = nil
                    channelDelegate?.onExitFullscreen()
                    inFullscreen = false
                }
            }
        }
        replaceGestureHandlerIfNeeded()
    }

    public func initializeWindowIdJS() {
        if let windowId = windowId {
            if #available(iOS 14.0, *) {
                let contentWorlds = configuration.userContentController.getContentWorlds(
                    with: windowId)
                for contentWorld in contentWorlds {
                    let source = WINDOW_ID_INITIALIZE_JS_SOURCE.replacingOccurrences(
                        of: PluginScriptsUtil.VAR_PLACEHOLDER_VALUE, with: String(windowId))
                    evaluateJavascript(source: source, contentWorld: contentWorld)
                }
            } else {
                let source = WINDOW_ID_INITIALIZE_JS_SOURCE.replacingOccurrences(
                    of: PluginScriptsUtil.VAR_PLACEHOLDER_VALUE, with: String(windowId))
                evaluateJavascript(source: source)
            }
        }
    }

    public func goBackOrForward(steps: Int) {
        if canGoBackOrForward(steps: steps) {
            if steps > 0 {
                let index = steps - 1
                go(to: self.backForwardList.forwardList[index])
            } else if steps < 0 {
                let backListLength = self.backForwardList.backList.count
                let index = backListLength + steps
                go(to: self.backForwardList.backList[index])
            }
        }
    }

    public func canGoBackOrForward(steps: Int) -> Bool {
        let currentIndex = self.backForwardList.backList.count
        return (steps >= 0)
            ? steps <= self.backForwardList.forwardList.count
            : currentIndex + steps >= 0
    }

    public func takeScreenshot(
        with: [String: Any?]?, completionHandler: @escaping (_ screenshot: Data?) -> Void
    ) {
        var snapshotConfiguration: WKSnapshotConfiguration? = nil
        if let with = with {
            snapshotConfiguration = WKSnapshotConfiguration()
            if let rect = with["rect"] as? [String: Double] {
                snapshotConfiguration!.rect = CGRect.fromMap(map: rect)
            }
            if let snapshotWidth = with["snapshotWidth"] as? Double {
                snapshotConfiguration!.snapshotWidth = NSNumber(value: snapshotWidth)
            }
            if let afterScreenUpdates = with["afterScreenUpdates"] as? Bool {
                snapshotConfiguration!.afterScreenUpdates = afterScreenUpdates
            }
        }
        takeSnapshot(
            with: snapshotConfiguration,
            completionHandler: { (image, error) -> Void in
                var imageData: Data? = nil
                if let screenshot = image {
                    if let with = with {
                        switch with["compressFormat"] as! String {
                        case "JPEG":
                            let quality = Float(with["quality"] as! Int) / 100
                            imageData = screenshot.jpegData(compressionQuality: CGFloat(quality))
                            break
                        case "PNG":
                            imageData = screenshot.pngData()
                            break
                        default:
                            imageData = screenshot.pngData()
                        }
                    } else {
                        imageData = screenshot.pngData()
                    }
                }
                completionHandler(imageData)
            })
    }

    public func createPdf(
        configuration: [String: Any?]?, completionHandler: @escaping (_ pdf: Data?) -> Void
    ) {
        let pdfConfiguration: WKPDFConfiguration = .init()
        if let configuration = configuration {
            if let rect = configuration["rect"] as? [String: Double] {
                pdfConfiguration.rect = CGRect.fromMap(map: rect)
            }
        }
        createPDF(configuration: pdfConfiguration) { (result) in
            switch result {
            case .success(let data):
                completionHandler(data)
                return
            case .failure(let error):
                print(error.localizedDescription)
                completionHandler(nil)
                return
            }
        }
    }

    public func createWebArchiveData(
        dataCompletionHandler: @escaping (_ webArchiveData: Data?) -> Void
    ) {
        createWebArchiveData(completionHandler: { (result) in
            switch result {
            case .success(let data):
                dataCompletionHandler(data)
                return
            case .failure(let error):
                print(error.localizedDescription)
                dataCompletionHandler(nil)
                return
            }
        })
    }

    public func saveWebArchive(
        filePath: String, autoname: Bool, completionHandler: @escaping (_ path: String?) -> Void
    ) {
        createWebArchiveData(dataCompletionHandler: { (webArchiveData) in
            if let webArchiveData = webArchiveData {
                var localUrl = URL(fileURLWithPath: filePath)
                if autoname {
                    if let url = self.url {
                        // tries to mimic Android saveWebArchive method
                        let invalidCharacters = CharacterSet(charactersIn: "\\/:*?\"<>|")
                            .union(.newlines)
                            .union(.illegalCharacters)
                            .union(.controlCharacters)

                        let currentPageUrlFileName = url.path
                            .components(separatedBy: invalidCharacters)
                            .joined(separator: "")

                        let fullPath = filePath + "/" + currentPageUrlFileName + ".webarchive"
                        localUrl = URL(fileURLWithPath: fullPath)
                    } else {
                        completionHandler(nil)
                        return
                    }
                }
                do {
                    try webArchiveData.write(to: localUrl)
                    completionHandler(localUrl.path)
                } catch {
                    // Catch any errors
                    print(error.localizedDescription)
                    completionHandler(nil)
                }
            } else {
                completionHandler(nil)
            }
        })
    }

    public func loadUrl(urlRequest: URLRequest, allowingReadAccessTo: URL?) {
        loadUrl(
            urlRequest: urlRequest,
            allowingReadAccessTo: allowingReadAccessTo,
            overridingNavigationPolicy: true
        )
    }

    /// Issue #394: `overridingNavigationPolicy: false` lets the load go
    /// through `decidePolicyFor` (URLValidationManager + the Dart
    /// `shouldOverrideUrlLoading`) normally. The `createWebViewWith` fallback
    /// — loading a `window.open` popup in this WebView when the host does not
    /// handle `onCreateWindow` — uses it, so the popup is not silently exempt
    /// from the host's navigation policy (6.1.5 behaved that way). The
    /// Dart-facing entry points keep `true`: a load initiated from Dart must
    /// not re-trigger the app's own policy (issue #132).
    func loadUrl(
        urlRequest: URLRequest, allowingReadAccessTo: URL?,
        overridingNavigationPolicy: Bool
    ) {
        performLoad { [weak self] in
            guard let self = self else { return }
            if overridingNavigationPolicy {
                self.isNavigatingWithCustomAction = true
            }
            let url = urlRequest.url!

            if #available(iOS 9.0, *), let allowingReadAccessTo = allowingReadAccessTo,
                url.scheme == "file", allowingReadAccessTo.scheme == "file"
            {
                self.loadFileURL(url, allowingReadAccessTo: allowingReadAccessTo)
            } else {
                self.load(urlRequest)
            }
        }
    }

    public func postUrl(url: URL, postData: Data) {
        performLoad { [weak self] in
            guard let self = self else { return }
            var request = URLRequest(url: url)

            request.addValue("application/x-www-form-urlencoded", forHTTPHeaderField: "Content-Type")
            request.httpMethod = "POST"
            request.httpBody = postData
            self.load(request)
        }
    }

    public func loadData(
        data: String, mimeType: String, encoding: String, baseUrl: URL, allowingReadAccessTo: URL?
    ) {
        performLoad { [weak self] in
            guard let self = self else { return }
            if #available(iOS 9.0, *), let allowingReadAccessTo = allowingReadAccessTo,
                baseUrl.scheme == "file", allowingReadAccessTo.scheme == "file"
            {
                self.loadFileURL(baseUrl, allowingReadAccessTo: allowingReadAccessTo)
            }

            if #available(iOS 9.0, *) {
                self.load(
                    data.data(using: .utf8)!, mimeType: mimeType, characterEncodingName: encoding,
                    baseURL: baseUrl)
            } else {
                self.loadHTMLString(data, baseURL: baseUrl)
            }
        }
    }

    public func loadFile(assetFilePath: String) throws {
        if let plugin = plugin {
            let assetURL = try Util.getUrlAsset(plugin: plugin, assetFilePath: assetFilePath)
            let urlRequest = URLRequest(url: assetURL)
            loadUrl(urlRequest: urlRequest, allowingReadAccessTo: nil)
        }
    }

    // MARK: - WebContent readiness gate (first-load race)

    private func debugLog(_ msg: String) {
        print("ZIKZAK_DEBUG: \(msg)")
    }

    /// Runs a navigation, queuing it until the WebContent process is fully up.
    ///
    /// A `load` issued while the WKWebView WebContent process is still booting is
    /// silently dropped (no didStart/didFinish/didFail — the navigation simply
    /// never happens). `evaluateJavaScript` is queued by WebKit until the process
    /// and its default JS context exist, so the readiness gate's completion is the
    /// exact "process ready" signal. Until then we hold the latest load in
    /// `pendingFirstLoad`; only the most recent is kept because a newer navigation
    /// supersedes an earlier one.
    private func performLoad(_ load: @escaping () -> Void) {
        debugLog("PERFORM ready=\(isWebContentReady)")
        if isWebContentReady {
            load()
        } else {
            pendingFirstLoad = load
        }
    }

    /// Arms the WebContent readiness gate. Mirrors the macOS InAppWebView and
    /// `HeadlessInAppWebViewManager.run()`'s process-readiness ping:
    /// `evaluateJavaScript("true")` is queued by WebKit until the WebContent
    /// process is fully up, so its completion handler is the exact "process
    /// ready" signal. Once ready we flush any load queued during init or from
    /// onWebViewCreated — no timeout constant required.
    private func armWebContentReadinessGate() {
        debugLog("ARM gate")
        self.evaluateJavaScript("true") { [weak self] (_, error) in
            self?.debugLog("GATE_CB err=\(error?.localizedDescription ?? "nil")")
            DispatchQueue.main.async { [weak self] in
                guard let self = self else { return }
                self.isWebContentReady = true
                if let pending = self.pendingFirstLoad {
                    self.pendingFirstLoad = nil
                    debugLog("GATE_FLUSH")
                    pending()
                } else {
                    debugLog("GATE_NO_PENDING")
                }
            }
        }
    }

    // MARK: - Content blockers (#349)

    ///Serializes WKContentRuleList compilations: the completion of a stale
    ///compilation must not re-add rules that a newer settings update removed.
    private var contentRuleListCompileToken = 0

    ///True while the latest `contentBlockers` compilation is in flight; the
    ///initial load is held back until it settles.
    private var isCompilingContentRuleLists = false

    ///The initial load, held while `isCompilingContentRuleLists` is true.
    private var pendingContentRuleListLoad: (() -> Void)?

    ///Derives the WKContentRuleListStore identifier from the compiled rule
    ///content (SHA-256 hex). The previous fixed "ContentBlockingRules"
    ///identifier was recompiled across app launches and webviews against the
    ///persistent store, and WebKit can fail to deliver that recompilation's
    ///completion — which silently orphaned the initial load held on it (#349).
    ///A content-derived identifier gives every distinct ruleset its own store
    ///slot and identical rulesets a deterministic cache hit.
    private func contentRuleListIdentifier(forRules blockRules: String?) -> String {
        let digest = SHA256.hash(data: Data((blockRules ?? "").utf8))
        return digest.map { String(format: "%02x", $0) }.joined()
    }

    ///Compiles `contentBlockers` into a WKContentRuleList and adds it to the
    ///configuration's userContentController (mirrors the macOS #338 funnel).
    ///Compilation is asynchronous; loads routed through
    ///`loadAfterContentRuleLists` wait for it to settle — on success AND on
    ///error, so a compile failure can never orphan the initial navigation.
    func applyContentBlockers(_ contentBlockers: [[String: [String: Any]]]) {
        configuration.userContentController.removeAllContentRuleLists()
        guard !contentBlockers.isEmpty else {
            return
        }
        do {
            let jsonData = try JSONSerialization.data(
                withJSONObject: contentBlockers, options: [])
            let blockRules = String(data: jsonData, encoding: .utf8)
            contentRuleListCompileToken += 1
            let token = contentRuleListCompileToken
            isCompilingContentRuleLists = true
            WKContentRuleListStore.default().compileContentRuleList(
                forIdentifier: contentRuleListIdentifier(forRules: blockRules),
                encodedContentRuleList: blockRules
            ) { [weak self] (contentRuleList, error) in
                DispatchQueue.main.async {
                    guard let self = self,
                        token == self.contentRuleListCompileToken
                    else {
                        return
                    }
                    self.isCompilingContentRuleLists = false
                    if let error = error {
                        print(error.localizedDescription)
                    } else if let contentRuleList = contentRuleList {
                        self.configuration.userContentController.add(contentRuleList)
                    }
                    if let pendingLoad = self.pendingContentRuleListLoad {
                        self.pendingContentRuleListLoad = nil
                        pendingLoad()
                    }
                }
            }
        } catch {
            print(error.localizedDescription)
        }
    }

    ///Runs `load` once any in-flight content-rule compilation has settled, so
    ///a navigation never starts before the rules it must obey are installed —
    ///and is never orphaned by a compile error or an undelivered completion
    ///(#349).
    func loadAfterContentRuleLists(_ load: @escaping () -> Void) {
        if isCompilingContentRuleLists {
            pendingContentRuleListLoad = load
            return
        }
        load()
    }

    func setSettings(newSettings: InAppWebViewSettings, newSettingsMap: [String: Any]) {

        // MUST be the first! In this way, all the settings that uses evaluateJavaScript can be applied/blocked!
        if #available(iOS 13.0, *) {
            if newSettingsMap["applePayAPIEnabled"] != nil
                && settings?.applePayAPIEnabled != newSettings.applePayAPIEnabled
            {
                if let settings = settings {
                    settings.applePayAPIEnabled = newSettings.applePayAPIEnabled
                }
                if !newSettings.applePayAPIEnabled {
                    // re-add WKUserScripts for the next page load
                    prepareAndAddUserScripts()
                } else {
                    configuration.userContentController.removeAllUserScripts()
                }
            }
        }

        // webAuthenticationSupport is creation-time only: the underlying
        // WKWebViewConfiguration is immutable after the WKWebView is created,
        // so a runtime change is a no-op. Surface it instead of silently
        // dropping it (issue #272).
        if newSettingsMap["webAuthenticationSupport"] != nil
            && settings != nil && settings!.webAuthenticationSupport != newSettings.webAuthenticationSupport
        {
            print(
                "webAuthenticationSupport cannot be changed after the WebView has been created (WKWebViewConfiguration is immutable); ignoring the new value"
            )
        }

        if newSettingsMap["transparentBackground"] != nil
            && settings?.transparentBackground != newSettings.transparentBackground
        {
            if newSettings.transparentBackground {
                isOpaque = false
                backgroundColor = UIColor.clear
                scrollView.backgroundColor = UIColor.clear
            } else {
                isOpaque = true
                backgroundColor = nil
                scrollView.backgroundColor = UIColor(red: 1, green: 1, blue: 1, alpha: 1)
            }
        }

        if newSettingsMap["disallowOverScroll"] != nil
            && settings?.disallowOverScroll != newSettings.disallowOverScroll
        {
            if responds(to: #selector(getter: scrollView)) {
                scrollView.bounces = !newSettings.disallowOverScroll
            } else {
                for subview: UIView in subviews {
                    if subview is UIScrollView {
                        (subview as! UIScrollView).bounces = !newSettings.disallowOverScroll
                    }
                }
            }
        }

        if #available(iOS 9.0, *) {
            if newSettingsMap["incognito"] != nil && settings?.incognito != newSettings.incognito
                && newSettings.incognito
            {
                configuration.websiteDataStore = WKWebsiteDataStore.nonPersistent()
            } else if newSettingsMap["cacheEnabled"] != nil
                && settings?.cacheEnabled != newSettings.cacheEnabled && newSettings.cacheEnabled
            {
                configuration.websiteDataStore = WKWebsiteDataStore.default()
            }
        }

        if #available(iOS 11.0, *) {
            if newSettingsMap["sharedCookiesEnabled"] != nil
                && settings?.sharedCookiesEnabled != newSettings.sharedCookiesEnabled
                && newSettings.sharedCookiesEnabled
            {
                if !newSettings.incognito && !newSettings.cacheEnabled {
                    configuration.websiteDataStore = WKWebsiteDataStore.nonPersistent()
                }
                for cookie in HTTPCookieStorage.shared.cookies ?? [] {
                    configuration.websiteDataStore.httpCookieStore.setCookie(
                        cookie, completionHandler: nil)
                }
            }
            if newSettingsMap["accessibilityIgnoresInvertColors"] != nil
                && settings?.accessibilityIgnoresInvertColors
                    != newSettings.accessibilityIgnoresInvertColors
            {
                accessibilityIgnoresInvertColors = newSettings.accessibilityIgnoresInvertColors
            }
            if newSettingsMap["contentInsetAdjustmentBehavior"] != nil
                && settings?.contentInsetAdjustmentBehavior
                    != newSettings.contentInsetAdjustmentBehavior
            {
                scrollView.contentInsetAdjustmentBehavior =
                    UIScrollView.ContentInsetAdjustmentBehavior.init(
                        rawValue: newSettings.contentInsetAdjustmentBehavior)!
            }
        }

        if newSettingsMap["enableViewportScale"] != nil
            && settings?.enableViewportScale != newSettings.enableViewportScale
        {
            if !newSettings.enableViewportScale {
                if configuration.userContentController.userScripts.contains(
                    ENABLE_VIEWPORT_SCALE_JS_PLUGIN_SCRIPT)
                {
                    configuration.userContentController.removePluginScript(
                        ENABLE_VIEWPORT_SCALE_JS_PLUGIN_SCRIPT)
                    evaluateJavaScript(NOT_ENABLE_VIEWPORT_SCALE_JS_SOURCE)
                }
            } else {
                evaluateJavaScript(ENABLE_VIEWPORT_SCALE_JS_SOURCE)
                configuration.userContentController.addUserScript(
                    ENABLE_VIEWPORT_SCALE_JS_PLUGIN_SCRIPT)
            }
        }

        if newSettingsMap["supportZoom"] != nil && settings?.supportZoom != newSettings.supportZoom
        {
            // Update native scroll view zoom support
            scrollView.isMultipleTouchEnabled = newSettings.supportZoom
            scrollView.bouncesZoom = newSettings.supportZoom

            // Update JavaScript-based zoom control
            if newSettings.supportZoom {
                if configuration.userContentController.userScripts.contains(
                    NOT_SUPPORT_ZOOM_JS_PLUGIN_SCRIPT)
                {
                    configuration.userContentController.removePluginScript(
                        NOT_SUPPORT_ZOOM_JS_PLUGIN_SCRIPT)
                    evaluateJavaScript(SUPPORT_ZOOM_JS_SOURCE)
                }
            } else {
                evaluateJavaScript(NOT_SUPPORT_ZOOM_JS_SOURCE)
                configuration.userContentController.addUserScript(NOT_SUPPORT_ZOOM_JS_PLUGIN_SCRIPT)
            }
        }

        if newSettingsMap["useOnLoadResource"] != nil
            && settings?.useOnLoadResource != newSettings.useOnLoadResource
        {
            if let applePayAPIEnabled = settings?.applePayAPIEnabled, !applePayAPIEnabled {
                enablePluginScriptAtRuntime(
                    flagVariable: FLAG_VARIABLE_FOR_ON_LOAD_RESOURCE_JS_SOURCE,
                    enable: newSettings.useOnLoadResource,
                    pluginScript: ON_LOAD_RESOURCE_JS_PLUGIN_SCRIPT)
            } else {
                newSettings.useOnLoadResource = false
            }
        }

        if newSettingsMap["useShouldInterceptAjaxRequest"] != nil
            && settings?.useShouldInterceptAjaxRequest != newSettings.useShouldInterceptAjaxRequest
        {
            if let applePayAPIEnabled = settings?.applePayAPIEnabled, !applePayAPIEnabled {
                enablePluginScriptAtRuntime(
                    flagVariable: FLAG_VARIABLE_FOR_SHOULD_INTERCEPT_AJAX_REQUEST_JS_SOURCE,
                    enable: newSettings.useShouldInterceptAjaxRequest,
                    pluginScript: INTERCEPT_AJAX_REQUEST_JS_PLUGIN_SCRIPT)
            } else {
                newSettings.useShouldInterceptAjaxRequest = false
            }
        }

        if newSettingsMap["interceptOnlyAsyncAjaxRequests"] != nil
            && settings?.interceptOnlyAsyncAjaxRequests
                != newSettings.interceptOnlyAsyncAjaxRequests
        {
            if let applePayAPIEnabled = settings?.applePayAPIEnabled, !applePayAPIEnabled,
                let interceptOnlyAsyncAjaxRequestsPluginScript =
                    interceptOnlyAsyncAjaxRequestsPluginScript
            {
                enablePluginScriptAtRuntime(
                    flagVariable: FLAG_VARIABLE_FOR_INTERCEPT_ONLY_ASYNC_AJAX_REQUESTS_JS_SOURCE,
                    enable: newSettings.interceptOnlyAsyncAjaxRequests,
                    pluginScript: interceptOnlyAsyncAjaxRequestsPluginScript)
            }
        }

        if newSettingsMap["useShouldInterceptFetchRequest"] != nil
            && settings?.useShouldInterceptFetchRequest
                != newSettings.useShouldInterceptFetchRequest
        {
            if let applePayAPIEnabled = settings?.applePayAPIEnabled, !applePayAPIEnabled {
                enablePluginScriptAtRuntime(
                    flagVariable: FLAG_VARIABLE_FOR_SHOULD_INTERCEPT_FETCH_REQUEST_JS_SOURCE,
                    enable: newSettings.useShouldInterceptFetchRequest,
                    pluginScript: INTERCEPT_FETCH_REQUEST_JS_PLUGIN_SCRIPT)
            } else {
                newSettings.useShouldInterceptFetchRequest = false
            }
        }

        if newSettingsMap["mediaPlaybackRequiresUserGesture"] != nil
            && settings?.mediaPlaybackRequiresUserGesture
                != newSettings.mediaPlaybackRequiresUserGesture
        {
            if #available(iOS 10.0, *) {
                configuration.mediaTypesRequiringUserActionForPlayback =
                    (newSettings.mediaPlaybackRequiresUserGesture) ? .all : []
            } else {
                // Fallback on earlier versions
                configuration.mediaPlaybackRequiresUserAction =
                    newSettings.mediaPlaybackRequiresUserGesture
            }
        }

        if newSettingsMap["allowsInlineMediaPlayback"] != nil
            && settings?.allowsInlineMediaPlayback != newSettings.allowsInlineMediaPlayback
        {
            configuration.allowsInlineMediaPlayback = newSettings.allowsInlineMediaPlayback
        }

        if newSettingsMap["suppressesIncrementalRendering"] != nil
            && settings?.suppressesIncrementalRendering
                != newSettings.suppressesIncrementalRendering
        {
            configuration.suppressesIncrementalRendering =
                newSettings.suppressesIncrementalRendering
        }

        if newSettingsMap["allowsBackForwardNavigationGestures"] != nil
            && settings?.allowsBackForwardNavigationGestures
                != newSettings.allowsBackForwardNavigationGestures
        {
            allowsBackForwardNavigationGestures = newSettings.allowsBackForwardNavigationGestures
        }

        if newSettingsMap["javaScriptCanOpenWindowsAutomatically"] != nil
            && settings?.javaScriptCanOpenWindowsAutomatically
                != newSettings.javaScriptCanOpenWindowsAutomatically
        {
            configuration.preferences.javaScriptCanOpenWindowsAutomatically =
                newSettings.javaScriptCanOpenWindowsAutomatically
        }

        if newSettingsMap["minimumFontSize"] != nil
            && settings?.minimumFontSize != newSettings.minimumFontSize
        {
            configuration.preferences.minimumFontSize = CGFloat(newSettings.minimumFontSize)
        }

        if newSettingsMap["selectionGranularity"] != nil
            && settings?.selectionGranularity != newSettings.selectionGranularity
        {
            configuration.selectionGranularity = WKSelectionGranularity.init(
                rawValue: newSettings.selectionGranularity)!
        }

        if #available(iOS 10.0, *) {
            if newSettingsMap["ignoresViewportScaleLimits"] != nil
                && settings?.ignoresViewportScaleLimits != newSettings.ignoresViewportScaleLimits
            {
                configuration.ignoresViewportScaleLimits = newSettings.ignoresViewportScaleLimits
            }

            if newSettingsMap["dataDetectorTypes"] != nil
                && settings?.dataDetectorTypes != newSettings.dataDetectorTypes
            {
                var dataDetectorTypes = WKDataDetectorTypes.init(rawValue: 0)
                for type in newSettings.dataDetectorTypes {
                    let dataDetectorType = Util.getDataDetectorType(type: type)
                    dataDetectorTypes = WKDataDetectorTypes(
                        rawValue: dataDetectorTypes.rawValue | dataDetectorType.rawValue)
                }
                configuration.dataDetectorTypes = dataDetectorTypes
            }
        }

        if #available(iOS 13.0, *) {
            if newSettingsMap["isFraudulentWebsiteWarningEnabled"] != nil
                && settings?.isFraudulentWebsiteWarningEnabled
                    != newSettings.isFraudulentWebsiteWarningEnabled
            {
                configuration.preferences.isFraudulentWebsiteWarningEnabled =
                    newSettings.isFraudulentWebsiteWarningEnabled
            }
            if newSettingsMap["preferredContentMode"] != nil
                && settings?.preferredContentMode != newSettings.preferredContentMode
            {
                configuration.defaultWebpagePreferences.preferredContentMode =
                    WKWebpagePreferences.ContentMode(rawValue: newSettings.preferredContentMode)!
            }
            if newSettingsMap["automaticallyAdjustsScrollIndicatorInsets"] != nil
                && settings?.automaticallyAdjustsScrollIndicatorInsets
                    != newSettings.automaticallyAdjustsScrollIndicatorInsets
            {
                scrollView.automaticallyAdjustsScrollIndicatorInsets =
                    newSettings.automaticallyAdjustsScrollIndicatorInsets
            }
        }

        if newSettingsMap["disableVerticalScroll"] != nil
            && settings?.disableVerticalScroll != newSettings.disableVerticalScroll
        {
            scrollView.showsVerticalScrollIndicator = !newSettings.disableVerticalScroll
        }
        if newSettingsMap["disableHorizontalScroll"] != nil
            && settings?.disableHorizontalScroll != newSettings.disableHorizontalScroll
        {
            scrollView.showsHorizontalScrollIndicator = !newSettings.disableHorizontalScroll
        }

        if newSettingsMap["verticalScrollBarEnabled"] != nil
            && settings?.verticalScrollBarEnabled != newSettings.verticalScrollBarEnabled
        {
            scrollView.showsVerticalScrollIndicator = newSettings.verticalScrollBarEnabled
        }
        if newSettingsMap["horizontalScrollBarEnabled"] != nil
            && settings?.horizontalScrollBarEnabled != newSettings.horizontalScrollBarEnabled
        {
            scrollView.showsHorizontalScrollIndicator = newSettings.horizontalScrollBarEnabled
        }

        if newSettingsMap["isDirectionalLockEnabled"] != nil
            && settings?.isDirectionalLockEnabled != newSettings.isDirectionalLockEnabled
        {
            scrollView.isDirectionalLockEnabled = newSettings.isDirectionalLockEnabled
        }

        if newSettingsMap["decelerationRate"] != nil
            && settings?.decelerationRate != newSettings.decelerationRate
        {
            scrollView.decelerationRate = Util.getDecelerationRate(
                type: newSettings.decelerationRate)
        }
        if newSettingsMap["alwaysBounceVertical"] != nil
            && settings?.alwaysBounceVertical != newSettings.alwaysBounceVertical
        {
            scrollView.alwaysBounceVertical = newSettings.alwaysBounceVertical
        }
        if newSettingsMap["alwaysBounceHorizontal"] != nil
            && settings?.alwaysBounceHorizontal != newSettings.alwaysBounceHorizontal
        {
            scrollView.alwaysBounceHorizontal = newSettings.alwaysBounceHorizontal
        }
        if #available(iOS 17.4, *) {
            if newSettingsMap["bouncesHorizontally"] != nil,
                let newValue = newSettings.bouncesHorizontally,
                settings?.bouncesHorizontally != newValue
            {
                scrollView.bouncesHorizontally = newValue
            }
            if newSettingsMap["bouncesVertically"] != nil,
                let newValue = newSettings.bouncesVertically,
                settings?.bouncesVertically != newValue
            {
                scrollView.bouncesVertically = newValue
            }
        }
        if newSettingsMap["scrollsToTop"] != nil
            && settings?.scrollsToTop != newSettings.scrollsToTop
        {
            scrollView.scrollsToTop = newSettings.scrollsToTop
        }
        if newSettingsMap["isPagingEnabled"] != nil
            && settings?.isPagingEnabled != newSettings.isPagingEnabled
        {
            scrollView.scrollsToTop = newSettings.isPagingEnabled
        }
        if newSettingsMap["maximumZoomScale"] != nil
            && settings?.maximumZoomScale != newSettings.maximumZoomScale
        {
            scrollView.maximumZoomScale = CGFloat(newSettings.maximumZoomScale)
        }
        if newSettingsMap["minimumZoomScale"] != nil
            && settings?.minimumZoomScale != newSettings.minimumZoomScale
        {
            scrollView.minimumZoomScale = CGFloat(newSettings.minimumZoomScale)
        }

        if #available(iOS 9.0, *) {
            if newSettingsMap["allowsLinkPreview"] != nil
                && settings?.allowsLinkPreview != newSettings.allowsLinkPreview
            {
                allowsLinkPreview = newSettings.allowsLinkPreview
            }
            if newSettingsMap["allowsAirPlayForMediaPlayback"] != nil
                && settings?.allowsAirPlayForMediaPlayback
                    != newSettings.allowsAirPlayForMediaPlayback
            {
                configuration.allowsAirPlayForMediaPlayback =
                    newSettings.allowsAirPlayForMediaPlayback
            }
            if newSettingsMap["allowsPictureInPictureMediaPlayback"] != nil
                && settings?.allowsPictureInPictureMediaPlayback
                    != newSettings.allowsPictureInPictureMediaPlayback
            {
                configuration.allowsPictureInPictureMediaPlayback =
                    newSettings.allowsPictureInPictureMediaPlayback
            }
            if newSettingsMap["applicationNameForUserAgent"] != nil
                && settings?.applicationNameForUserAgent != newSettings.applicationNameForUserAgent
                && newSettings.applicationNameForUserAgent != ""
            {
                configuration.applicationNameForUserAgent = newSettings.applicationNameForUserAgent
            }
            if newSettingsMap["userAgent"] != nil && settings?.userAgent != newSettings.userAgent
                && newSettings.userAgent != ""
            {
                customUserAgent = newSettings.userAgent
            }
        }

        if newSettingsMap["allowUniversalAccessFromFileURLs"] != nil
            && settings?.allowUniversalAccessFromFileURLs
                != newSettings.allowUniversalAccessFromFileURLs
        {
            configuration.setValue(
                newSettings.allowUniversalAccessFromFileURLs,
                forKey: "allowUniversalAccessFromFileURLs")
        }

        if newSettingsMap["allowFileAccessFromFileURLs"] != nil
            && settings?.allowFileAccessFromFileURLs != newSettings.allowFileAccessFromFileURLs
        {
            configuration.preferences.setValue(
                newSettings.allowFileAccessFromFileURLs, forKey: "allowFileAccessFromFileURLs")
        }

        if newSettingsMap["clearCache"] != nil && newSettings.clearCache {
            clearCache()
        }

        if newSettingsMap["javaScriptEnabled"] != nil
            && settings?.javaScriptEnabled != newSettings.javaScriptEnabled
        {
            configuration.preferences.javaScriptEnabled = newSettings.javaScriptEnabled
        }

        if #available(iOS 14.0, *) {
            if settings?.mediaType != newSettings.mediaType {
                mediaType = newSettings.mediaType
            }

            if newSettingsMap["pageZoom"] != nil && settings?.pageZoom != newSettings.pageZoom {
                pageZoom = CGFloat(newSettings.pageZoom)
            }

            if newSettingsMap["limitsNavigationsToAppBoundDomains"] != nil
                && settings?.limitsNavigationsToAppBoundDomains
                    != newSettings.limitsNavigationsToAppBoundDomains
            {
                configuration.limitsNavigationsToAppBoundDomains =
                    newSettings.limitsNavigationsToAppBoundDomains
            }

            if newSettingsMap["javaScriptEnabled"] != nil
                && settings?.javaScriptEnabled != newSettings.javaScriptEnabled
            {
                configuration.defaultWebpagePreferences.allowsContentJavaScript =
                    newSettings.javaScriptEnabled
            }
        }

        // #349: the inline compile block (fixed "ContentBlockingRules"
        // identifier, contentRuleList! force unwrap, error path that could
        // leave loads held on an undelivered completion) moved into the
        // shared applyContentBlockers funnel — same machinery as the initial
        // load and the InAppBrowser.
        if #available(iOS 11.0, *), newSettingsMap["contentBlockers"] != nil {
            applyContentBlockers(newSettings.contentBlockers)
        }

        if #available(iOS 15.0, *) {
            if newSettingsMap["upgradeKnownHostsToHTTPS"] != nil
                && settings?.upgradeKnownHostsToHTTPS != newSettings.upgradeKnownHostsToHTTPS
            {
                configuration.upgradeKnownHostsToHTTPS = newSettings.upgradeKnownHostsToHTTPS
            }
            if newSettingsMap["isTextInteractionEnabled"] != nil
                && settings?.isTextInteractionEnabled != newSettings.isTextInteractionEnabled
            {
                configuration.preferences.isTextInteractionEnabled =
                    newSettings.isTextInteractionEnabled
            }
            if newSettingsMap["underPageBackgroundColor"] != nil,
                settings?.underPageBackgroundColor != newSettings.underPageBackgroundColor,
                let underPageBackgroundColor = newSettings.underPageBackgroundColor,
                !underPageBackgroundColor.isEmpty
            {
                self.underPageBackgroundColor = UIColor(hexString: underPageBackgroundColor)
            }
        }
        if #available(iOS 15.4, *) {
            if newSettingsMap["isSiteSpecificQuirksModeEnabled"] != nil,
                settings?.isSiteSpecificQuirksModeEnabled
                    != newSettings.isSiteSpecificQuirksModeEnabled
            {
                configuration.preferences.isSiteSpecificQuirksModeEnabled =
                    newSettings.isSiteSpecificQuirksModeEnabled
            }
            if newSettingsMap["isElementFullscreenEnabled"] != nil,
                settings?.isElementFullscreenEnabled != newSettings.isElementFullscreenEnabled
            {
                configuration.preferences.isElementFullscreenEnabled =
                    newSettings.isElementFullscreenEnabled
            }
        }
        if #available(iOS 15.5, *) {
            if (newSettingsMap["minimumViewportInset"] != nil
                && settings?.minimumViewportInset != newSettings.minimumViewportInset)
                || (newSettingsMap["maximumViewportInset"] != nil
                    && settings?.maximumViewportInset != newSettings.maximumViewportInset),
                let minViewportInset = newSettings.minimumViewportInset,
                let maxViewportInset = newSettings.maximumViewportInset
            {
                setMinimumViewportInset(minViewportInset, maximumViewportInset: maxViewportInset)
            }
        }
        if #available(iOS 16.0, *) {
            if newSettingsMap["isFindInteractionEnabled"] != nil,
                settings?.isFindInteractionEnabled != newSettings.isFindInteractionEnabled
            {
                isFindInteractionEnabled = newSettings.isFindInteractionEnabled
            }
        }
        if #available(iOS 16.4, *) {
            if newSettingsMap["isInspectable"] != nil,
                settings?.isInspectable != newSettings.isInspectable
            {
                isInspectable = newSettings.isInspectable
            }
            if newSettingsMap["shouldPrintBackgrounds"] != nil,
                settings?.shouldPrintBackgrounds != newSettings.shouldPrintBackgrounds
            {
                configuration.preferences.shouldPrintBackgrounds =
                    newSettings.shouldPrintBackgrounds
            }
        }

        scrollView.isScrollEnabled =
            !(newSettings.disableVerticalScroll && newSettings.disableHorizontalScroll)

        self.settings = newSettings
    }

    func getSettings() -> [String: Any?]? {
        if self.settings == nil {
            return nil
        }
        return self.settings!.getRealSettings(obj: self)
    }

    public func enablePluginScriptAtRuntime(
        flagVariable: String, enable: Bool, pluginScript: PluginScript
    ) {
        evaluateJavascript(source: flagVariable) { (alreadyLoaded) in
            if let alreadyLoaded = alreadyLoaded as? Bool, alreadyLoaded {
                let enableSource = "\(flagVariable) = \(enable);"
                if #available(iOS 14.0, *), pluginScript.requiredInAllContentWorlds {
                    for contentWorld in self.configuration.userContentController.contentWorlds {
                        self.evaluateJavaScript(
                            enableSource, frame: nil, contentWorld: contentWorld,
                            completionHandler: nil)
                    }
                } else {
                    self.evaluateJavaScript(enableSource, completionHandler: nil)
                }
                if !enable {
                    self.configuration.userContentController.removePluginScripts(
                        with: pluginScript.groupName!)
                }
            } else if enable {
                if #available(iOS 14.0, *), pluginScript.requiredInAllContentWorlds {
                    for contentWorld in self.configuration.userContentController.contentWorlds {
                        self.evaluateJavaScript(
                            pluginScript.source, frame: nil, contentWorld: contentWorld,
                            completionHandler: nil)
                        self.configuration.userContentController.addPluginScript(pluginScript)
                    }
                } else {
                    self.evaluateJavaScript(pluginScript.source, completionHandler: nil)
                    self.configuration.userContentController.addPluginScript(pluginScript)
                }
                self.configuration.userContentController.sync(scriptMessageHandler: self)
            }
        }
    }

    @available(*, deprecated, message: "Use InAppWebViewManager.clearAllCache instead.")
    public func clearCache() {
        if #available(iOS 9.0, *) {
            let date = NSDate(timeIntervalSince1970: 0)
            WKWebsiteDataStore.default().removeData(
                ofTypes: WKWebsiteDataStore.allWebsiteDataTypes(), modifiedSince: date as Date,
                completionHandler: {})
        } else {
            var libraryPath = NSSearchPathForDirectoriesInDomains(
                FileManager.SearchPathDirectory.libraryDirectory,
                FileManager.SearchPathDomainMask.userDomainMask, false
            ).first!
            libraryPath += "/Cookies"

            do {
                try FileManager.default.removeItem(atPath: libraryPath)
            } catch {
                print("can't clear cache")
            }
            URLCache.shared.removeAllCachedResponses()
        }
    }

    public func injectDeferredObject(
        source: String, withWrapper jsWrapper: String?, completionHandler: ((Any?) -> Void)? = nil
    ) {
        var jsToInject = source
        if let wrapper = jsWrapper {
            let jsonData: Data? = try? JSONSerialization.data(withJSONObject: [source], options: [])
            let sourceArrayString = String(data: jsonData!, encoding: .utf8)
            let sourceString: String? = (sourceArrayString! as NSString).substring(
                with: NSRange(location: 1, length: (sourceArrayString?.count ?? 0) - 2))
            jsToInject = String(format: wrapper, sourceString!)
        }

        evaluateJavaScript(jsToInject) { (value, error) in
            guard let completionHandler = completionHandler else {
                return
            }

            if let error = error {
                let userInfo = (error as NSError).userInfo
                let errorMessage =
                    userInfo["WKJavaScriptExceptionMessage"] ?? userInfo["NSLocalizedDescription"]
                    as? String ?? error.localizedDescription
                self.channelDelegate?.onConsoleMessage(
                    message: String(describing: errorMessage), messageLevel: 3)
            }

            if value == nil {
                completionHandler(nil)
                return
            }

            completionHandler(value)
        }
    }

    public func injectDeferredObject(
        source: String, contentWorld: WKContentWorld, withWrapper jsWrapper: String?,
        completionHandler: ((Any?) -> Void)? = nil
    ) {
        var jsToInject = source
        if let wrapper = jsWrapper {
            let jsonData: Data? = try? JSONSerialization.data(withJSONObject: [source], options: [])
            let sourceArrayString = String(data: jsonData!, encoding: .utf8)
            let sourceString: String? = (sourceArrayString! as NSString).substring(
                with: NSRange(location: 1, length: (sourceArrayString?.count ?? 0) - 2))
            jsToInject = String(format: wrapper, sourceString!)
        }

        jsToInject = configuration.userContentController.generateCodeForScriptEvaluation(
            scriptMessageHandler: self, source: jsToInject, contentWorld: contentWorld)

        evaluateJavaScript(jsToInject, frame: nil, contentWorld: contentWorld) { (evalResult) in
            guard let completionHandler = completionHandler else {
                return
            }

            switch evalResult {
            case .success(let value):
                completionHandler(value)
                return
            case .failure(let error):
                let userInfo = (error as NSError).userInfo
                let errorMessage =
                    userInfo["WKJavaScriptExceptionMessage"] ?? userInfo["NSLocalizedDescription"]
                    as? String ?? error.localizedDescription
                self.channelDelegate?.onConsoleMessage(
                    message: String(describing: errorMessage), messageLevel: 3)
                break
            }

            completionHandler(nil)
        }
    }

    // Two arms on purpose (#330, #333). WebKit annotates the completion block
    // `WK_SWIFT_UI_ACTOR` from the iOS 18 / macOS 15 SDKs on, and every Swift 6
    // toolchain bundles such an SDK, hence the compiler check. The annotated
    // form on an older SDK stops overriding the superclass (hard build failure,
    // #330). The plain form on a Swift 6 SDK still compiles, but its block type
    // no longer matches WebKit's and the first evaluation crashes in
    // objc_retain with SIGBUS (#332). Upstream flutter_inappwebview carries the
    // same split.
#if compiler(>=6.0)
    public override func evaluateJavaScript(
        _ javaScriptString: String,
        completionHandler: (@MainActor @Sendable (Any?, (any Error)?) -> Void)? = nil
    ) {
        if let applePayAPIEnabled = settings?.applePayAPIEnabled, applePayAPIEnabled {
            completionHandler?(nil, nil)
            return
        }
        super.evaluateJavaScript(javaScriptString, completionHandler: completionHandler)
    }
#else
    public override func evaluateJavaScript(
        _ javaScriptString: String,
        completionHandler: ((Any?, Error?) -> Void)? = nil
    ) {
        if let applePayAPIEnabled = settings?.applePayAPIEnabled, applePayAPIEnabled {
            completionHandler?(nil, nil)
            return
        }
        super.evaluateJavaScript(javaScriptString, completionHandler: completionHandler)
    }
#endif

    public func evaluateJavaScript(
        _ javaScript: String, frame: WKFrameInfo? = nil, contentWorld: WKContentWorld,
        completionHandler: ((Result<Any, Error>) -> Void)? = nil
    ) {
        if let applePayAPIEnabled = settings?.applePayAPIEnabled, applePayAPIEnabled {
            return
        }
        super.evaluateJavaScript(
            javaScript, in: frame, in: contentWorld, completionHandler: completionHandler)
    }

    public func evaluateJavascript(source: String, completionHandler: ((Any?) -> Void)? = nil) {
        injectDeferredObject(source: source, withWrapper: nil, completionHandler: completionHandler)
    }

    public func evaluateJavascript(
        source: String, contentWorld: WKContentWorld, completionHandler: ((Any?) -> Void)? = nil
    ) {
        injectDeferredObject(
            source: source, contentWorld: contentWorld, withWrapper: nil,
            completionHandler: completionHandler)
    }

    public func callAsyncJavaScript(
        _ functionBody: String, arguments: [String: Any] = [:], frame: WKFrameInfo? = nil,
        contentWorld: WKContentWorld, completionHandler: ((Result<Any, Error>) -> Void)? = nil
    ) {
        if let applePayAPIEnabled = settings?.applePayAPIEnabled, applePayAPIEnabled {
            return
        }
        super.callAsyncJavaScript(
            functionBody, arguments: arguments, in: frame, in: contentWorld,
            completionHandler: completionHandler)
    }

    public func callAsyncJavaScript(
        functionBody: String, arguments: [String: Any], contentWorld: WKContentWorld,
        completionHandler: ((Any?) -> Void)? = nil
    ) {
        let jsToInject = configuration.userContentController.generateCodeForScriptEvaluation(
            scriptMessageHandler: self, source: functionBody, contentWorld: contentWorld)

        callAsyncJavaScript(
            jsToInject, arguments: arguments, frame: nil, contentWorld: contentWorld
        ) { (evalResult) in
            guard let completionHandler = completionHandler else {
                return
            }

            var body: [String: Any?] = [
                "value": nil,
                "error": nil,
            ]

            switch evalResult {
            case .success(let value):
                body["value"] = value
                break
            case .failure(let error):
                let userInfo = (error as NSError).userInfo
                body["error"] =
                    userInfo["WKJavaScriptExceptionMessage"] ?? userInfo["NSLocalizedDescription"]
                    as? String ?? error.localizedDescription
                self.channelDelegate?.onConsoleMessage(
                    message: String(describing: body["error"]), messageLevel: 3)
                break
            }

            completionHandler(body)
        }
    }

    public func callAsyncJavaScript(
        functionBody: String, arguments: [String: Any], completionHandler: ((Any?) -> Void)? = nil
    ) {
        if let applePayAPIEnabled = settings?.applePayAPIEnabled, applePayAPIEnabled {
            completionHandler?(nil)
        }

        var jsToInject = functionBody

        let resultUuid = NSUUID().uuidString
        if let completionHandler = completionHandler {
            callAsyncJavaScriptBelowIOS14Results[resultUuid] = completionHandler
        }

        var functionArgumentNamesList: [String] = []
        var functionArgumentValuesList: [String] = []
        let keys = arguments.keys
        keys.forEach { (key) in
            functionArgumentNamesList.append(key)
            functionArgumentValuesList.append("obj.\(key)")
        }

        let functionArgumentNames = functionArgumentNamesList.joined(separator: ", ")
        let functionArgumentValues = functionArgumentValuesList.joined(separator: ", ")

        jsToInject =
            CALL_ASYNC_JAVASCRIPT_BELOW_IOS_14_WRAPPER_JS
            .replacingOccurrences(
                of: PluginScriptsUtil.VAR_FUNCTION_ARGUMENT_NAMES, with: functionArgumentNames
            )
            .replacingOccurrences(
                of: PluginScriptsUtil.VAR_FUNCTION_ARGUMENT_VALUES, with: functionArgumentValues
            )
            .replacingOccurrences(
                of: PluginScriptsUtil.VAR_FUNCTION_ARGUMENTS_OBJ,
                with: Util.JSONStringify(value: arguments)
            )
            .replacingOccurrences(of: PluginScriptsUtil.VAR_FUNCTION_BODY, with: jsToInject)
            .replacingOccurrences(of: PluginScriptsUtil.VAR_RESULT_UUID, with: resultUuid)

        evaluateJavaScript(jsToInject) { (value, error) in
            if let error = error {
                let userInfo = (error as NSError).userInfo
                let errorMessage =
                    userInfo["WKJavaScriptExceptionMessage"] ?? userInfo["NSLocalizedDescription"]
                    as? String ?? error.localizedDescription
                self.channelDelegate?.onConsoleMessage(
                    message: String(describing: errorMessage), messageLevel: 3)
                completionHandler?(nil)
                self.callAsyncJavaScriptBelowIOS14Results.removeValue(forKey: resultUuid)
            }
        }
    }

    public func injectJavascriptFileFromUrl(
        urlFile: String, scriptHtmlTagAttributes: [String: Any?]?
    ) {
        var scriptAttributes = ""
        if let scriptHtmlTagAttributes = scriptHtmlTagAttributes {
            if let typeAttr = scriptHtmlTagAttributes["type"] as? String {
                scriptAttributes +=
                    " script.type = '\(typeAttr.replacingOccurrences(of: "\'", with: "\\'"))'; "
            }
            if let idAttr = scriptHtmlTagAttributes["id"] as? String {
                let scriptIdEscaped = idAttr.replacingOccurrences(of: "\'", with: "\\'")
                scriptAttributes += " script.id = '\(scriptIdEscaped)'; "
                scriptAttributes += """
                    script.onload = function() {
                        if (window.\(JAVASCRIPT_BRIDGE_NAME) != null) {
                            window.\(JAVASCRIPT_BRIDGE_NAME).callHandler('onInjectedScriptLoaded', '\(scriptIdEscaped)');
                        }
                    };
                    """
                scriptAttributes += """
                    script.onerror = function() {
                        if (window.\(JAVASCRIPT_BRIDGE_NAME) != null) {
                            window.\(JAVASCRIPT_BRIDGE_NAME).callHandler('onInjectedScriptError', '\(scriptIdEscaped)');
                        }
                    };
                    """
            }
            if let asyncAttr = scriptHtmlTagAttributes["async"] as? Bool, asyncAttr {
                scriptAttributes += " script.async = true; "
            }
            if let deferAttr = scriptHtmlTagAttributes["defer"] as? Bool, deferAttr {
                scriptAttributes += " script.defer = true; "
            }
            if let crossOriginAttr = scriptHtmlTagAttributes["crossOrigin"] as? String {
                scriptAttributes +=
                    " script.crossOrigin = '\(crossOriginAttr.replacingOccurrences(of: "\'", with: "\\'"))'; "
            }
            if let integrityAttr = scriptHtmlTagAttributes["integrity"] as? String {
                scriptAttributes +=
                    " script.integrity = '\(integrityAttr.replacingOccurrences(of: "\'", with: "\\'"))'; "
            }
            if let noModuleAttr = scriptHtmlTagAttributes["noModule"] as? Bool, noModuleAttr {
                scriptAttributes += " script.noModule = true; "
            }
            if let nonceAttr = scriptHtmlTagAttributes["nonce"] as? String {
                scriptAttributes +=
                    " script.nonce = '\(nonceAttr.replacingOccurrences(of: "\'", with: "\\'"))'; "
            }
            if let referrerPolicyAttr = scriptHtmlTagAttributes["referrerPolicy"] as? String {
                scriptAttributes +=
                    " script.referrerPolicy = '\(referrerPolicyAttr.replacingOccurrences(of: "\'", with: "\\'"))'; "
            }
        }
        let jsWrapper =
            "(function(d) { var script = d.createElement('script'); \(scriptAttributes) script.src = %@; d.body.appendChild(script); })(document);"
        injectDeferredObject(source: urlFile, withWrapper: jsWrapper, completionHandler: nil)
    }

    public func injectCSSCode(source: String) {
        let jsWrapper =
            "(function(d) { var style = d.createElement('style'); style.innerHTML = %@; d.head.appendChild(style); })(document);"
        injectDeferredObject(source: source, withWrapper: jsWrapper, completionHandler: nil)
    }

    public func injectCSSFileFromUrl(urlFile: String, cssLinkHtmlTagAttributes: [String: Any?]?) {
        var cssLinkAttributes = ""
        var alternateStylesheet = ""
        if let cssLinkHtmlTagAttributes = cssLinkHtmlTagAttributes {
            if let idAttr = cssLinkHtmlTagAttributes["id"] as? String {
                cssLinkAttributes +=
                    " link.id = '\(idAttr.replacingOccurrences(of: "\'", with: "\\'"))'; "
            }
            if let mediaAttr = cssLinkHtmlTagAttributes["media"] as? String {
                cssLinkAttributes +=
                    " link.media = '\(mediaAttr.replacingOccurrences(of: "\'", with: "\\'"))'; "
            }
            if let crossOriginAttr = cssLinkHtmlTagAttributes["crossOrigin"] as? String {
                cssLinkAttributes +=
                    " link.crossOrigin = '\(crossOriginAttr.replacingOccurrences(of: "\'", with: "\\'"))'; "
            }
            if let integrityAttr = cssLinkHtmlTagAttributes["integrity"] as? String {
                cssLinkAttributes +=
                    " link.integrity = '\(integrityAttr.replacingOccurrences(of: "\'", with: "\\'"))'; "
            }
            if let referrerPolicyAttr = cssLinkHtmlTagAttributes["referrerPolicy"] as? String {
                cssLinkAttributes +=
                    " link.referrerPolicy = '\(referrerPolicyAttr.replacingOccurrences(of: "\'", with: "\\'"))'; "
            }
            if let disabledAttr = cssLinkHtmlTagAttributes["disabled"] as? Bool, disabledAttr {
                cssLinkAttributes += " link.disabled = true; "
            }
            if let alternateAttr = cssLinkHtmlTagAttributes["alternate"] as? Bool, alternateAttr {
                alternateStylesheet = "alternate "
            }
            if let titleAttr = cssLinkHtmlTagAttributes["title"] as? String {
                cssLinkAttributes +=
                    " link.title = '\(titleAttr.replacingOccurrences(of: "\'", with: "\\'"))'; "
            }
        }
        let jsWrapper =
            "(function(d) { var link = d.createElement('link'); link.rel='\(alternateStylesheet)stylesheet', link.type='text/css'; \(cssLinkAttributes) link.href = %@; d.head.appendChild(link); })(document);"
        injectDeferredObject(source: urlFile, withWrapper: jsWrapper, completionHandler: nil)
    }

    public func getCopyBackForwardList() -> [String: Any] {
        let currentList = backForwardList
        let currentIndex = currentList.backList.count
        var completeList = currentList.backList
        if currentList.currentItem != nil {
            completeList.append(currentList.currentItem!)
        }
        completeList.append(contentsOf: currentList.forwardList)

        var history: [[String: String]] = []

        for historyItem in completeList {
            var historyItemMap: [String: String] = [:]
            historyItemMap["originalUrl"] = historyItem.initialURL.absoluteString
            historyItemMap["title"] = historyItem.title
            historyItemMap["url"] = historyItem.url.absoluteString
            history.append(historyItemMap)
        }

        var result: [String: Any] = [:]
        result["list"] = history
        result["currentIndex"] = currentIndex

        return result
    }

    @available(iOS 15.0, *)
    public func webView(
        _ webView: WKWebView,
        requestMediaCapturePermissionFor origin: WKSecurityOrigin,
        initiatedByFrame frame: WKFrameInfo,
        type: WKMediaCaptureType,
        decisionHandler: @escaping (WKPermissionDecision) -> Void
    ) {
        let origin =
            "\(origin.protocol)://\(origin.host)\(origin.port != 0 ? ":" + String(origin.port) : "")"
        let permissionRequest = PermissionRequest(
            origin: origin, resources: [type.rawValue], frame: frame)

        var decisionHandlerCalled = false
        let callback = WebViewChannelDelegate.PermissionRequestCallback()
        callback.nonNullSuccess = { (response: PermissionResponse) in
            if let action = response.action {
                decisionHandlerCalled = true
                switch action {
                case 1:
                    decisionHandler(.grant)
                    break
                case 2:
                    decisionHandler(.prompt)
                    break
                default:
                    decisionHandler(.deny)
                }
                return false
            }
            return true
        }
        callback.defaultBehaviour = { (response: PermissionResponse?) in
            if !decisionHandlerCalled {
                decisionHandlerCalled = true
                decisionHandler(.deny)
            }
        }
        callback.error = { [weak callback] (code: String, message: String?, details: Any?) in
            print(code + ", " + (message ?? ""))
            callback?.defaultBehaviour(nil)
        }

        if let channelDelegate = channelDelegate {
            channelDelegate.onPermissionRequest(request: permissionRequest, callback: callback)
        } else {
            callback.defaultBehaviour(nil)
        }
    }

    @available(iOS 15.0, *)
    public func webView(
        _ webView: WKWebView,
        requestDeviceOrientationAndMotionPermissionFor origin: WKSecurityOrigin,
        initiatedByFrame frame: WKFrameInfo,
        decisionHandler: @escaping (WKPermissionDecision) -> Void
    ) {
        let origin =
            "\(origin.protocol)://\(origin.host)\(origin.port != 0 ? ":" + String(origin.port) : "")"
        let permissionRequest = PermissionRequest(
            origin: origin, resources: ["deviceOrientationAndMotion"], frame: frame)

        var decisionHandlerCalled = false
        let callback = WebViewChannelDelegate.PermissionRequestCallback()
        callback.nonNullSuccess = { (response: PermissionResponse) in
            if let action = response.action {
                decisionHandlerCalled = true
                switch action {
                case 1:
                    decisionHandler(.grant)
                    break
                case 2:
                    decisionHandler(.prompt)
                    break
                default:
                    decisionHandler(.deny)
                }
                return false
            }
            return true
        }
        callback.defaultBehaviour = { (response: PermissionResponse?) in
            if !decisionHandlerCalled {
                decisionHandlerCalled = true
                decisionHandler(.deny)
            }
        }
        callback.error = { [weak callback] (code: String, message: String?, details: Any?) in
            print(code + ", " + (message ?? ""))
            callback?.defaultBehaviour(nil)
        }

        if let channelDelegate = channelDelegate {
            channelDelegate.onPermissionRequest(request: permissionRequest, callback: callback)
        } else {
            callback.defaultBehaviour(nil)
        }
    }

    public func webView(
        _ webView: WKWebView,
        decidePolicyFor navigationAction: WKNavigationAction,
        preferences: WKWebpagePreferences,
        decisionHandler: @escaping (WKNavigationActionPolicy, WKWebpagePreferences) -> Void
    ) {
        self.webView(
            webView, decidePolicyFor: navigationAction,
            decisionHandler: { (navigationActionPolicy) -> Void in
                decisionHandler(navigationActionPolicy, preferences)
            })
    }

    public func download(
        _ download: WKDownload, decideDestinationUsing response: URLResponse,
        suggestedFilename: String, completionHandler: @escaping (URL?) -> Void
    ) {
        if let url = response.url, let useOnDownloadStart = settings?.useOnDownloadStart,
            useOnDownloadStart
        {
            // Every response-stage dispatch reports the same header, or the
            // consumer cannot tell an attachment from an inline render (#382).
            let disposition = (response as? HTTPURLResponse)?
                .value(forHTTPHeaderField: "Content-Disposition")
            let downloadStartRequest = DownloadStartRequest(
                url: url.absoluteString,
                userAgent: nil,
                contentDisposition: disposition,
                mimeType: response.mimeType,
                contentLength: response.expectedContentLength,
                suggestedFilename: suggestedFilename,
                textEncodingName: response.textEncodingName)
            channelDelegate?.onDownloadStartRequest(request: downloadStartRequest)
        }
        download.delegate = nil
        // cancel the download
        completionHandler(nil)
    }

    public func webView(
        _ webView: WKWebView, navigationResponse: WKNavigationResponse,
        didBecome download: WKDownload
    ) {
        let response = navigationResponse.response
        if let url = response.url, let useOnDownloadStart = settings?.useOnDownloadStart,
            useOnDownloadStart
        {
            // The canonical attachment case (`application/octet-stream`,
            // `application/zip`) reaches the download pipeline through THIS
            // handoff, so the header that justified the download has to be
            // reported here too (#382).
            let disposition = (response as? HTTPURLResponse)?
                .value(forHTTPHeaderField: "Content-Disposition")
            let downloadStartRequest = DownloadStartRequest(
                url: url.absoluteString,
                userAgent: nil,
                contentDisposition: disposition,
                mimeType: response.mimeType,
                contentLength: response.expectedContentLength,
                suggestedFilename: response.suggestedFilename,
                textEncodingName: response.textEncodingName)
            channelDelegate?.onDownloadStartRequest(request: downloadStartRequest)
        }
        download.delegate = nil
    }

    public func webView(
        _ webView: WKWebView,
        decidePolicyFor navigationAction: WKNavigationAction,
        decisionHandler: @escaping (WKNavigationActionPolicy) -> Void
    ) {
        if isNavigatingWithCustomAction {
            isNavigatingWithCustomAction = false
            decisionHandler(.allow)
            return
        }

        let validator = URLValidationManager()
        // Unknown custom schemes are handed to the host navigation delegate
        // instead of being cancelled here, so the classification is computed
        // once and reused as the default answer below. Re-deriving it from
        // `validateURL` would run a host-installed custom validator twice per
        // navigation and could disagree with this gate.
        let preDelegateDecision: URLValidationManager.PreDelegateDecision =
            navigationAction.request.url.map {
                validator.decisionBeforeHostDelegate($0)
            } ?? .allow
        if preDelegateDecision == .block {
            decisionHandler(.cancel)
            return
        }

        var decisionHandlerCalled = false
        let callback = WebViewChannelDelegate.ShouldOverrideUrlLoadingCallback()
        callback.nonNullSuccess = { (response: WKNavigationActionPolicy) in
            decisionHandlerCalled = true
            decisionHandler(response)
            return false
        }
        callback.defaultBehaviour = { (response: WKNavigationActionPolicy?) in
            if !decisionHandlerCalled {
                decisionHandlerCalled = true
                // Fail-closed: the pre-delegate gate lets unknown custom schemes
                // through so the host can inspect them, so a navigation that no
                // host policy handled is still cancelled.
                decisionHandler(preDelegateDecision == .allow ? .allow : .cancel)
                if preDelegateDecision == .deferToHost,
                    navigationAction.targetFrame?.isMainFrame ?? true
                {
                    self.reportUnhandledCustomScheme(navigationAction.request)
                }
            }
        }
        callback.error = { [weak callback] (code: String, message: String?, details: Any?) in
            print(code + ", " + (message ?? ""))
            callback?.defaultBehaviour(nil)
        }

        let runCallback = {
            if let useShouldOverrideUrlLoading = self.settings?.useShouldOverrideUrlLoading,
                useShouldOverrideUrlLoading, let channelDelegate = self.channelDelegate
            {
                channelDelegate.shouldOverrideUrlLoading(
                    navigationAction: navigationAction, callback: callback)
            } else {
                callback.defaultBehaviour(nil)
            }
        }

        if windowId != nil, !windowCreated {
            windowBeforeCreatedCallbacks.append(runCallback)
        } else {
            runCallback()
        }
    }

    /// Tells the host app about a blocked app-specific scheme navigation, with
    /// the same events as a load the web view cannot handle.
    private func reportUnhandledCustomScheme(_ request: URLRequest) {
        channelDelegate?.onLoadStart(url: request.url?.absoluteString)
        channelDelegate?.onReceivedError(
            request: WebResourceRequest.init(fromURLRequest: request),
            error: WebResourceError(
                type: URLError.unsupportedURL.rawValue,
                errorDescription: "unsupported URL"))
    }

    public func webView(
        _ webView: WKWebView,
        decidePolicyFor navigationResponse: WKNavigationResponse,
        decisionHandler: @escaping (WKNavigationResponsePolicy) -> Void
    ) {
        if let response = navigationResponse.response as? HTTPURLResponse,
            response.statusCode >= 400
        {
            let request = WebResourceRequest.init(fromWKNavigationResponse: navigationResponse)
            let errorResponse = WebResourceResponse.init(
                fromWKNavigationResponse: navigationResponse)
            channelDelegate?.onReceivedHttpError(request: request, errorResponse: errorResponse)
        }

        let useOnNavigationResponse = settings?.useOnNavigationResponse

        if useOnNavigationResponse != nil, useOnNavigationResponse! {
            var decisionHandlerCalled = false
            let callback = WebViewChannelDelegate.NavigationResponseCallback()
            callback.nonNullSuccess = { (response: WKNavigationResponsePolicy) in
                decisionHandlerCalled = true
                decisionHandler(response)
                return false
            }
            callback.defaultBehaviour = { (response: WKNavigationResponsePolicy?) in
                if !decisionHandlerCalled {
                    decisionHandlerCalled = true
                    decisionHandler(.allow)
                }
            }
            callback.error = { [weak callback] (code: String, message: String?, details: Any?) in
                print(code + ", " + (message ?? ""))
                callback?.defaultBehaviour(nil)
            }

            if let channelDelegate = channelDelegate {
                channelDelegate.onNavigationResponse(
                    navigationResponse: navigationResponse, callback: callback)
            } else {
                callback.defaultBehaviour(nil)
            }
        }

        if let useOnDownloadStart = settings?.useOnDownloadStart, useOnDownloadStart {
            if #available(iOS 14.5, *), !navigationResponse.canShowMIMEType,
                useOnNavigationResponse == nil || !useOnNavigationResponse!
            {
                decisionHandler(.download)
                return
            } else {
                // A response the WebView CAN show must render (#382, mirrors
                // the macOS #374 fix): WebKit renders `application/json`,
                // `image/*`, `application/pdf` and friends, so classifying by
                // the MIME type alone cancelled every main-frame navigation
                // whose type did not start with `text/`. The only header that
                // turns a displayable navigation into a download is
                // `Content-Disposition: attachment`.
                let httpResponse = navigationResponse.response as? HTTPURLResponse
                let disposition = httpResponse?.value(forHTTPHeaderField: "Content-Disposition")
                // Only the disposition TYPE decides attachment vs inline: the
                // parameters (`filename=`, the RFC 5987 `filename*=`) are
                // arbitrary text, so `inline; filename="attachment.pdf"`
                // must still render.
                let dispositionType = disposition?
                    .split(separator: ";", maxSplits: 1, omittingEmptySubsequences: true)
                    .first?
                    .trimmingCharacters(in: .whitespaces)
                    .lowercased()
                let isAttachment = dispositionType == "attachment"
                let mimeType = navigationResponse.response.mimeType
                if let url = navigationResponse.response.url, navigationResponse.isForMainFrame {
                    if url.scheme != "file", isAttachment {
                        let downloadStartRequest = DownloadStartRequest(
                            url: url.absoluteString,
                            userAgent: nil,
                            contentDisposition: disposition,
                            mimeType: mimeType,
                            contentLength: navigationResponse.response.expectedContentLength,
                            suggestedFilename: navigationResponse.response.suggestedFilename,
                            textEncodingName: navigationResponse.response.textEncodingName)
                        channelDelegate?.onDownloadStartRequest(request: downloadStartRequest)
                        if useOnNavigationResponse == nil || !useOnNavigationResponse! {
                            decisionHandler(.cancel)
                        }
                        return
                    }
                }
            }
        }

        if useOnNavigationResponse == nil || !useOnNavigationResponse! {
            decisionHandler(.allow)
        }
    }

    public func webView(
        _ webView: WKWebView, didStartProvisionalNavigation navigation: WKNavigation!
    ) {
        currentOriginalUrl = url
        lastTouchPoint = nil

        disposeWebMessageChannels()
        initializeWindowIdJS()

        if #available(iOS 14.0, *) {
            configuration.userContentController.resetContentWorlds(windowId: windowId)
        }

        channelDelegate?.onLoadStart(url: url?.absoluteString)

        inAppBrowserDelegate?.didStartNavigation(url: url)
    }

    public func webView(_ webView: WKWebView, didFinish navigation: WKNavigation!) {
        initializeWindowIdJS()

        InAppWebView.credentialsProposed = []
        evaluateJavaScript(PLATFORM_READY_JS_SOURCE, completionHandler: nil)

        // sometimes scrollView.contentSize doesn't fit all the frame.size available
        // so, we call setNeedsLayout to redraw the layout
        let webViewFrameSize = frame.size
        let scrollViewSize = scrollView.contentSize
        if scrollViewSize.width < webViewFrameSize.width
            || scrollViewSize.height < webViewFrameSize.height
        {
            setNeedsLayout()
        }

        channelDelegate?.onLoadStop(url: url?.absoluteString)

        inAppBrowserDelegate?.didFinishNavigation(url: url)

        firstNavigationCompleted?()
    }

    public func webView(
        _ view: WKWebView,
        didFailProvisionalNavigation navigation: WKNavigation!,
        withError error: Error
    ) {
        webView(view, didFail: navigation, withError: error)
    }

    public func webView(
        _ webView: WKWebView, didFail navigation: WKNavigation!, withError error: Error
    ) {
        InAppWebView.credentialsProposed = []

        var urlError: URL = url ?? URL(string: "about:blank")!
        var errorCode = -1
        var errorDescription =
            "domain=\(error._domain), code=\(error._code), \(error.localizedDescription)"

        if let info = error as? URLError {
            if let failingURL = info.failingURL {
                urlError = failingURL
            }
            errorCode = info.code.rawValue
            errorDescription = info.localizedDescription
        } else if let info = error._userInfo as? [String: Any] {
            if let failingUrl = info[NSURLErrorFailingURLErrorKey] as? URL {
                urlError = failingUrl
            }
            if let failingUrlString = info[NSURLErrorFailingURLStringErrorKey] as? String,
                let failingUrl = URL(string: failingUrlString)
            {
                urlError = failingUrl
            }
        }

        let webResourceRequest = WebResourceRequest(url: urlError, headers: nil)
        let webResourceError = WebResourceError(type: errorCode, errorDescription: errorDescription)

        channelDelegate?.onReceivedError(request: webResourceRequest, error: webResourceError)

        inAppBrowserDelegate?.didFailNavigation(url: url, error: error)

        firstNavigationCompleted?()
    }

    public func webView(
        _ webView: WKWebView, didReceive challenge: URLAuthenticationChallenge,
        completionHandler: @escaping (URLSession.AuthChallengeDisposition, URLCredential?) -> Void
    ) {
        var completionHandlerCalled = false
        if challenge.protectionSpace.authenticationMethod == NSURLAuthenticationMethodHTTPBasic
            || challenge.protectionSpace.authenticationMethod == NSURLAuthenticationMethodDefault
            || challenge.protectionSpace.authenticationMethod == NSURLAuthenticationMethodHTTPDigest
            || challenge.protectionSpace.authenticationMethod == NSURLAuthenticationMethodNegotiate
            || challenge.protectionSpace.authenticationMethod == NSURLAuthenticationMethodNTLM
        {
            let host = challenge.protectionSpace.host
            let prot = challenge.protectionSpace.protocol
            let realm = challenge.protectionSpace.realm
            let port = challenge.protectionSpace.port

            let callback = WebViewChannelDelegate.ReceivedHttpAuthRequestCallback()
            callback.nonNullSuccess = { (response: HttpAuthResponse) in
                if let action = response.action {
                    completionHandlerCalled = true
                    switch action {
                    case 0:
                        InAppWebView.credentialsProposed = []
                        // used .performDefaultHandling to maintain consistency with Android
                        // because .cancelAuthenticationChallenge will call webView(_:didFail:withError:)
                        completionHandler(.performDefaultHandling, nil)
                        //completionHandler(.cancelAuthenticationChallenge, nil)
                        break
                    case 1:
                        let username = response.username
                        let password = response.password
                        let permanentPersistence = response.permanentPersistence
                        let persistence =
                            (permanentPersistence)
                            ? URLCredential.Persistence.permanent
                            : URLCredential.Persistence.forSession
                        let credential = URLCredential(
                            user: username, password: password, persistence: persistence)
                        completionHandler(.useCredential, credential)
                        break
                    case 2:
                        if InAppWebView.credentialsProposed.count == 0 {
                            for (protectionSpace, credentials) in CredentialDatabase.credentialStore
                                .allCredentials
                            {
                                if protectionSpace.host == host && protectionSpace.realm == realm
                                    && protectionSpace.protocol == prot
                                    && protectionSpace.port == port
                                {
                                    for credential in credentials {
                                        InAppWebView.credentialsProposed.append(credential.value)
                                    }
                                    break
                                }
                            }
                        }
                        if InAppWebView.credentialsProposed.count == 0,
                            let credential = challenge.proposedCredential
                        {
                            InAppWebView.credentialsProposed.append(credential)
                        }

                        if let credential = InAppWebView.credentialsProposed.popLast() {
                            completionHandler(.useCredential, credential)
                        } else {
                            completionHandler(.performDefaultHandling, nil)
                        }
                        break
                    default:
                        InAppWebView.credentialsProposed = []
                        completionHandler(.performDefaultHandling, nil)
                    }
                    return false
                }
                return true
            }
            callback.defaultBehaviour = { (response: HttpAuthResponse?) in
                if !completionHandlerCalled {
                    completionHandlerCalled = true
                    completionHandler(.performDefaultHandling, nil)
                }
            }
            callback.error = { [weak callback] (code: String, message: String?, details: Any?) in
                print(code + ", " + (message ?? ""))
                callback?.defaultBehaviour(nil)
            }

            let runCallback = {
                if let channelDelegate = self.channelDelegate {
                    channelDelegate.onReceivedHttpAuthRequest(
                        challenge: HttpAuthenticationChallenge(fromChallenge: challenge),
                        callback: callback)
                } else {
                    callback.defaultBehaviour(nil)
                }
            }

            if windowId != nil, !windowCreated {
                windowBeforeCreatedCallbacks.append(runCallback)
            } else {
                runCallback()
            }
        } else if challenge.protectionSpace.authenticationMethod
            == NSURLAuthenticationMethodServerTrust
        {
            guard let serverTrust = challenge.protectionSpace.serverTrust else {
                completionHandler(.performDefaultHandling, nil)
                return
            }

            if let scheme = challenge.protectionSpace.protocol, scheme == "https" {
                // workaround for ProtectionSpace SSL Certificate
                // https://github.com/arrrrny/zikzak_inappwebview/issues/1678
                DispatchQueue.global(qos: .background).async {
                    if let sslCertificate = challenge.protectionSpace.sslCertificate {
                        DispatchQueue.main.async {
                            InAppWebView.sslCertificatesMap[challenge.protectionSpace.host] =
                                sslCertificate
                        }
                    }
                }
            }

            let callback = WebViewChannelDelegate.ReceivedServerTrustAuthRequestCallback()
            callback.nonNullSuccess = { (response: ServerTrustAuthResponse) in
                if let action = response.action {
                    completionHandlerCalled = true
                    switch action {
                    case 0:
                        InAppWebView.credentialsProposed = []
                        completionHandler(.cancelAuthenticationChallenge, nil)
                        break
                    case 1:
                        // workaround for https://github.com/arrrrny/zikzak_inappwebview/issues/1924
                        DispatchQueue.global(qos: .background).async {
                            let exceptions = SecTrustCopyExceptions(serverTrust)
                            SecTrustSetExceptions(serverTrust, exceptions)
                            let credential = URLCredential(trust: serverTrust)
                            completionHandler(.useCredential, credential)
                        }
                        break
                    default:
                        InAppWebView.credentialsProposed = []
                        completionHandler(.performDefaultHandling, nil)
                    }
                    return false
                }
                return true
            }
            callback.defaultBehaviour = { (response: ServerTrustAuthResponse?) in
                if !completionHandlerCalled {
                    completionHandlerCalled = true
                    completionHandler(.performDefaultHandling, nil)
                }
            }
            callback.error = { [weak callback] (code: String, message: String?, details: Any?) in
                print(code + ", " + (message ?? ""))
                callback?.defaultBehaviour(nil)
            }

            let runCallback = {
                if let channelDelegate = self.channelDelegate {
                    channelDelegate.onReceivedServerTrustAuthRequest(
                        challenge: ServerTrustChallenge(fromChallenge: challenge),
                        callback: callback)
                } else {
                    callback.defaultBehaviour(nil)
                }
            }

            if windowId != nil, !windowCreated {
                windowBeforeCreatedCallbacks.append(runCallback)
            } else {
                runCallback()
            }
        } else if challenge.protectionSpace.authenticationMethod
            == NSURLAuthenticationMethodClientCertificate
        {
            let callback = WebViewChannelDelegate.ReceivedClientCertRequestCallback()
            callback.nonNullSuccess = { (response: ClientCertResponse) in
                if let action = response.action {
                    completionHandlerCalled = true
                    switch action {
                    case 0:
                        completionHandler(.cancelAuthenticationChallenge, nil)
                        break
                    case 1:
                        let certificatePath = response.certificatePath
                        let certificatePassword = response.certificatePassword ?? ""

                        var path: String = certificatePath
                        do {
                            if let plugin = self.plugin {
                                path = try Util.getAbsPathAsset(
                                    plugin: plugin, assetFilePath: certificatePath)
                            }
                        } catch {}

                        if let PKCS12Data = NSData(contentsOfFile: path),
                            let identityAndTrust: IdentityAndTrust = self.extractIdentity(
                                PKCS12Data: PKCS12Data, password: certificatePassword)
                        {
                            let urlCredential: URLCredential = URLCredential(
                                identity: identityAndTrust.identityRef,
                                certificates: identityAndTrust.certArray as? [AnyObject],
                                persistence: URLCredential.Persistence.forSession)
                            completionHandler(.useCredential, urlCredential)
                        } else {
                            completionHandler(.performDefaultHandling, nil)
                        }

                        break
                    case 2:
                        completionHandler(.cancelAuthenticationChallenge, nil)
                        break
                    default:
                        completionHandler(.performDefaultHandling, nil)
                    }
                    return false
                }
                return true
            }
            callback.defaultBehaviour = { (response: ClientCertResponse?) in
                if !completionHandlerCalled {
                    completionHandlerCalled = true
                    completionHandler(.performDefaultHandling, nil)
                }
            }
            callback.error = { [weak callback] (code: String, message: String?, details: Any?) in
                print(code + ", " + (message ?? ""))
                callback?.defaultBehaviour(nil)
            }

            let runCallback = {
                if let channelDelegate = self.channelDelegate {
                    channelDelegate.onReceivedClientCertRequest(
                        challenge: ClientCertChallenge(fromChallenge: challenge), callback: callback
                    )
                } else {
                    callback.defaultBehaviour(nil)
                }
            }

            if windowId != nil, !windowCreated {
                windowBeforeCreatedCallbacks.append(runCallback)
            } else {
                runCallback()
            }
        } else {
            completionHandler(.performDefaultHandling, nil)
        }
    }

    struct IdentityAndTrust {
        var identityRef: SecIdentity
        var trust: SecTrust
        var certArray: AnyObject
    }

    func extractIdentity(PKCS12Data: NSData, password: String) -> IdentityAndTrust? {
        var identityAndTrust: IdentityAndTrust?
        var securityError: OSStatus = errSecSuccess

        var importResult: CFArray?
        securityError = SecPKCS12Import(
            PKCS12Data as NSData,
            [kSecImportExportPassphrase as String: password] as NSDictionary,
            &importResult
        )

        if securityError == errSecSuccess {
            let certItems: CFArray = importResult! as CFArray
            let certItemsArray: Array = certItems as Array
            let dict: AnyObject? = certItemsArray.first
            if let certEntry: Dictionary = dict as? [String: AnyObject] {
                // grab the identity
                let identityPointer: AnyObject? = certEntry["identity"]
                let secIdentityRef: SecIdentity = (identityPointer as! SecIdentity?)!
                // grab the trust
                let trustPointer: AnyObject? = certEntry["trust"]
                let trustRef: SecTrust = trustPointer as! SecTrust
                // grab the cert
                let chainPointer: AnyObject? = certEntry["chain"]
                identityAndTrust = IdentityAndTrust(
                    identityRef: secIdentityRef, trust: trustRef, certArray: chainPointer!)
            }
        } else {
            print("Security Error: " + securityError.description)
            if #available(iOS 11.3, *) {
                print(SecCopyErrorMessageString(securityError, nil) ?? "")
            }
        }
        return identityAndTrust
    }

    func createAlertDialog(
        message: String?, responseMessage: String?, confirmButtonTitle: String?,
        completionHandler: @escaping () -> Void
    ) {
        let title = responseMessage != nil && !responseMessage!.isEmpty ? responseMessage : message
        let okButton =
            confirmButtonTitle != nil && !confirmButtonTitle!.isEmpty
            ? confirmButtonTitle : NSLocalizedString("Ok", comment: "")
        let alertController = UIAlertController(
            title: title, message: nil,
            preferredStyle: UIAlertController.Style.alert)

        alertController.addAction(
            UIAlertAction(title: okButton, style: UIAlertAction.Style.default) {
                _ in completionHandler()
            }
        )

        guard
            let presentingViewController = inAppBrowserDelegate != nil
                ? inAppBrowserDelegate as? InAppBrowserWebViewController
                : window?.rootViewController
        else {
            completionHandler()
            return
        }
        presentingViewController.present(alertController, animated: true, completion: {})
    }

    public func webView(
        _ webView: WKWebView, runJavaScriptAlertPanelWithMessage message: String,
        initiatedByFrame frame: WKFrameInfo, completionHandler: @escaping () -> Void
    ) {

        if isPausedTimers {
            isPausedTimersCompletionHandler = completionHandler
            return
        }

        var completionHandlerCalled = false

        let callback = WebViewChannelDelegate.JsAlertCallback()
        callback.nonNullSuccess = { (response: JsAlertResponse) in
            if response.handledByClient {
                completionHandlerCalled = true
                let action = response.action ?? 1
                switch action {
                case 0:
                    completionHandler()
                    break
                default:
                    completionHandler()
                }
                return false
            }
            return true
        }
        callback.defaultBehaviour = { [weak self] (response: JsAlertResponse?) in
            if !completionHandlerCalled {
                completionHandlerCalled = true
                let responseMessage = response?.message
                let confirmButtonTitle = response?.confirmButtonTitle
                self?.createAlertDialog(
                    message: message, responseMessage: responseMessage,
                    confirmButtonTitle: confirmButtonTitle, completionHandler: completionHandler)
            }
        }
        callback.error = { (code: String, message: String?, details: Any?) in
            if !completionHandlerCalled {
                completionHandlerCalled = true
                print(code + ", " + (message ?? ""))
                completionHandler()
            }
        }

        if let channelDelegate = channelDelegate {
            channelDelegate.onJsAlert(
                url: frame.request.url, message: message, isMainFrame: frame.isMainFrame,
                callback: callback)
        } else {
            callback.defaultBehaviour(nil)
        }
    }

    func createConfirmDialog(
        message: String?, responseMessage: String?, confirmButtonTitle: String?,
        cancelButtonTitle: String?, completionHandler: @escaping (Bool) -> Void
    ) {
        let dialogMessage =
            responseMessage != nil && !responseMessage!.isEmpty ? responseMessage : message
        let okButton =
            confirmButtonTitle != nil && !confirmButtonTitle!.isEmpty
            ? confirmButtonTitle : NSLocalizedString("Ok", comment: "")
        let cancelButton =
            cancelButtonTitle != nil && !cancelButtonTitle!.isEmpty
            ? cancelButtonTitle : NSLocalizedString("Cancel", comment: "")

        let confirmController = UIAlertController(
            title: nil, message: dialogMessage, preferredStyle: .alert)

        confirmController.addAction(
            UIAlertAction(
                title: okButton, style: .default,
                handler: { (action) in
                    completionHandler(true)
                }))

        confirmController.addAction(
            UIAlertAction(
                title: cancelButton, style: .cancel,
                handler: { (action) in
                    completionHandler(false)
                }))

        guard
            let presentingViewController = inAppBrowserDelegate != nil
                ? inAppBrowserDelegate as? InAppBrowserWebViewController
                : window?.rootViewController
        else {
            completionHandler(false)
            return
        }
        presentingViewController.present(confirmController, animated: true, completion: nil)
    }

    public func webView(
        _ webView: WKWebView, runJavaScriptConfirmPanelWithMessage message: String,
        initiatedByFrame frame: WKFrameInfo,
        completionHandler: @escaping (Bool) -> Void
    ) {
        var completionHandlerCalled = false

        let callback = WebViewChannelDelegate.JsConfirmCallback()
        callback.nonNullSuccess = { (response: JsConfirmResponse) in
            if response.handledByClient {
                completionHandlerCalled = true
                let action = response.action ?? 1
                switch action {
                case 0:
                    completionHandler(true)
                    break
                case 1:
                    completionHandler(false)
                    break
                default:
                    completionHandler(false)
                }
                return false
            }
            return true
        }
        callback.defaultBehaviour = { [weak self] (response: JsConfirmResponse?) in
            if !completionHandlerCalled {
                completionHandlerCalled = true
                let responseMessage = response?.message
                let confirmButtonTitle = response?.confirmButtonTitle
                let cancelButtonTitle = response?.cancelButtonTitle
                self?.createConfirmDialog(
                    message: message, responseMessage: responseMessage,
                    confirmButtonTitle: confirmButtonTitle, cancelButtonTitle: cancelButtonTitle,
                    completionHandler: completionHandler)
            }
        }
        callback.error = { (code: String, message: String?, details: Any?) in
            if !completionHandlerCalled {
                completionHandlerCalled = true
                print(code + ", " + (message ?? ""))
                completionHandler(false)
            }
        }

        if let channelDelegate = channelDelegate {
            channelDelegate.onJsConfirm(
                url: frame.request.url, message: message, isMainFrame: frame.isMainFrame,
                callback: callback)
        } else {
            callback.defaultBehaviour(nil)
        }
    }

    func createPromptDialog(
        message: String, defaultValue: String?, responseMessage: String?,
        confirmButtonTitle: String?, cancelButtonTitle: String?, value: String?,
        completionHandler: @escaping (String?) -> Void
    ) {
        let dialogMessage =
            responseMessage != nil && !responseMessage!.isEmpty ? responseMessage : message
        let okButton =
            confirmButtonTitle != nil && !confirmButtonTitle!.isEmpty
            ? confirmButtonTitle : NSLocalizedString("Ok", comment: "")
        let cancelButton =
            cancelButtonTitle != nil && !cancelButtonTitle!.isEmpty
            ? cancelButtonTitle : NSLocalizedString("Cancel", comment: "")

        let promptController = UIAlertController(
            title: nil, message: dialogMessage, preferredStyle: .alert)

        promptController.addTextField { (textField) in
            textField.text = defaultValue
        }

        promptController.addAction(
            UIAlertAction(
                title: okButton, style: .default,
                handler: { (action) in
                    if let v = value {
                        completionHandler(v)
                    } else if let text = promptController.textFields?.first?.text {
                        completionHandler(text)
                    } else {
                        completionHandler("")
                    }
                }))

        promptController.addAction(
            UIAlertAction(
                title: cancelButton, style: .cancel,
                handler: { (action) in
                    completionHandler(nil)
                }))

        guard
            let presentingViewController = inAppBrowserDelegate != nil
                ? inAppBrowserDelegate as? InAppBrowserWebViewController
                : window?.rootViewController
        else {
            completionHandler(nil)
            return
        }
        presentingViewController.present(promptController, animated: true, completion: nil)
    }

    public func webView(
        _ webView: WKWebView, runJavaScriptTextInputPanelWithPrompt message: String,
        defaultText defaultValue: String?, initiatedByFrame frame: WKFrameInfo,
        completionHandler: @escaping (String?) -> Void
    ) {

        var completionHandlerCalled = false

        let callback = WebViewChannelDelegate.JsPromptCallback()
        callback.nonNullSuccess = { (response: JsPromptResponse) in
            if response.handledByClient {
                completionHandlerCalled = true
                let action = response.action ?? 1
                switch action {
                case 0:
                    completionHandler(response.value)
                    break
                case 1:
                    completionHandler(nil)
                    break
                default:
                    completionHandler(nil)
                }
                return false
            }
            return true
        }
        callback.defaultBehaviour = { [weak self] (response: JsPromptResponse?) in
            if !completionHandlerCalled {
                completionHandlerCalled = true
                let responseMessage = response?.message
                let confirmButtonTitle = response?.confirmButtonTitle
                let cancelButtonTitle = response?.cancelButtonTitle
                let value = response?.value
                self?.createPromptDialog(
                    message: message, defaultValue: defaultValue, responseMessage: responseMessage,
                    confirmButtonTitle: confirmButtonTitle,
                    cancelButtonTitle: cancelButtonTitle, value: value,
                    completionHandler: completionHandler)
            }
        }
        callback.error = { (code: String, message: String?, details: Any?) in
            if !completionHandlerCalled {
                completionHandlerCalled = true
                print(code + ", " + (message ?? ""))
                completionHandler(nil)
            }
        }

        if let channelDelegate = channelDelegate {
            channelDelegate.onJsPrompt(
                url: frame.request.url, message: message, defaultValue: defaultValue,
                isMainFrame: frame.isMainFrame, callback: callback)
        } else {
            callback.defaultBehaviour(nil)
        }
    }

    /// UIScrollViewDelegate is somehow bugged:
    /// if InAppWebView implements the UIScrollViewDelegate protocol and implement the scrollViewDidScroll event,
    /// then, when the user scrolls the content, the webview content is not rendered (just white space).
    /// Calling setNeedsLayout() resolves this problem, but, for some reason, the bounce effect is canceled.
    ///
    /// So, to track the same event, without implementing the scrollViewDidScroll event, we create
    /// an observer that observes the scrollView.contentOffset property.
    /// This way, we don't need to call setNeedsLayout() and all works fine.
    public func onScrollChanged(startedByUser: Bool, oldContentOffset: CGPoint?) {
        let disableVerticalScroll = settings?.disableVerticalScroll ?? false
        let disableHorizontalScroll = settings?.disableHorizontalScroll ?? false
        if startedByUser {
            if disableVerticalScroll && disableHorizontalScroll {
                scrollView.contentOffset = CGPoint(x: lastScrollX, y: lastScrollY)
            } else if disableVerticalScroll {
                if scrollView.contentOffset.y >= 0 || scrollView.contentOffset.y < 0 {
                    scrollView.contentOffset = CGPoint(
                        x: scrollView.contentOffset.x, y: lastScrollY)
                }
            } else if disableHorizontalScroll {
                if scrollView.contentOffset.x >= 0 || scrollView.contentOffset.x < 0 {
                    scrollView.contentOffset = CGPoint(
                        x: lastScrollX, y: scrollView.contentOffset.y)
                }
            }
        }
        if (!disableVerticalScroll && !disableHorizontalScroll)
            || (disableVerticalScroll && scrollView.contentOffset.x != oldContentOffset?.x)
            || (disableHorizontalScroll && scrollView.contentOffset.y != oldContentOffset?.y)
        {
            let x = Int(scrollView.contentOffset.x / scrollView.contentScaleFactor)
            let y = Int(scrollView.contentOffset.y / scrollView.contentScaleFactor)
            channelDelegate?.onScrollChanged(x: x, y: y)
        }
        lastScrollX = scrollView.contentOffset.x
        lastScrollY = scrollView.contentOffset.y

        let overScrolledHorizontally =
            lastScrollX < 0
            || lastScrollX > (scrollView.contentSize.width - scrollView.frame.size.width)
        let overScrolledVertically =
            lastScrollY < 0
            || lastScrollY > (scrollView.contentSize.height - scrollView.frame.size.height)
        if overScrolledHorizontally || overScrolledVertically {
            let x = Int(lastScrollX / scrollView.contentScaleFactor)
            let y = Int(lastScrollY / scrollView.contentScaleFactor)
            channelDelegate?.onOverScrolled(
                x: x, y: y,
                clampedX: overScrolledHorizontally,
                clampedY: overScrolledVertically)
        }
    }

    public func onContentSizeChanged(oldContentSize: CGSize) {
        channelDelegate?.onContentSizeChanged(
            oldContentSize: oldContentSize,
            newContentSize: scrollView.contentSize)
    }

    public func scrollViewDidZoom(_ scrollView: UIScrollView) {
        let newScale = Float(scrollView.zoomScale)
        if newScale != oldZoomScale {
            channelDelegate?.onZoomScaleChanged(newScale: newScale, oldScale: oldZoomScale)
            oldZoomScale = newScale
        }
    }

    public func webView(
        _ webView: WKWebView,
        createWebViewWith configuration: WKWebViewConfiguration,
        for navigationAction: WKNavigationAction,
        windowFeatures: WKWindowFeatures
    ) -> WKWebView? {

        var windowId: Int64 = 0
        let inAppWebViewManager = plugin?.inAppWebViewManager
        if let inAppWebViewManager = inAppWebViewManager {
            inAppWebViewManager.windowAutoincrementId += 1
            windowId = inAppWebViewManager.windowAutoincrementId
        }

        let windowWebView = InAppWebView(
            id: nil, plugin: nil, frame: self.bounds, configuration: configuration, contextMenu: nil
        )
        windowWebView.windowId = windowId

        let webViewTransport = WebViewTransport(
            webView: windowWebView,
            request: navigationAction.request
        )

        inAppWebViewManager?.windowWebViews[windowId] = webViewTransport

        let createWindowAction = CreateWindowAction(
            navigationAction: navigationAction, windowId: windowId, windowFeatures: windowFeatures,
            isDialog: nil)

        let semaphore = DispatchSemaphore(value: 0)
        var shouldCreateWindow = true

        let callback = WebViewChannelDelegate.CreateWindowCallback()
        callback.nonNullSuccess = { (handledByClient: Bool) in
            shouldCreateWindow = !handledByClient
            if handledByClient {
                semaphore.signal()
            }
            return !handledByClient
        }
        callback.defaultBehaviour = { [weak self] (handledByClient: Bool?) in
            if inAppWebViewManager?.windowWebViews[windowId] != nil {
                inAppWebViewManager?.windowWebViews.removeValue(forKey: windowId)
            }
            self?.loadUrl(urlRequest: navigationAction.request, allowingReadAccessTo: nil, overridingNavigationPolicy: false)
            semaphore.signal()
        }
        callback.error = { [weak callback] (code: String, message: String?, details: Any?) in
            print(code + ", " + (message ?? ""))
            callback?.defaultBehaviour(nil)
        }

        if let channelDelegate = channelDelegate {
            channelDelegate.onCreateWindow(
                createWindowAction: createWindowAction, callback: callback)
        } else {
            callback.defaultBehaviour(nil)
        }

        let timeout = Date(timeIntervalSinceNow: 3.0)
        while semaphore.wait(timeout: .now()) == .timedOut {
            if !RunLoop.current.run(mode: .default, before: Date(timeIntervalSinceNow: 0.05)) {
                break
            }
            if Date() >= timeout {
                print("onCreateWindow callback timed out, defaulting to create window")
                break
            }
        }

        return shouldCreateWindow ? windowWebView : nil
    }

    public func webView(
        _ webView: WKWebView,
        authenticationChallenge challenge: URLAuthenticationChallenge,
        shouldAllowDeprecatedTLS decisionHandler: @escaping (Bool) -> Void
    ) {
        var decisionHandlerCalled = false
        let callback = WebViewChannelDelegate.ShouldAllowDeprecatedTLSCallback()
        callback.nonNullSuccess = { (action: Bool) in
            decisionHandlerCalled = true
            decisionHandler(action)
            return false
        }
        callback.defaultBehaviour = { (action: Bool?) in
            if !decisionHandlerCalled {
                decisionHandlerCalled = true
                decisionHandler(false)
            }
        }
        callback.error = { [weak callback] (code: String, message: String?, details: Any?) in
            print(code + ", " + (message ?? ""))
            callback?.defaultBehaviour(nil)
        }

        let runCallback = {
            if let channelDelegate = self.channelDelegate {
                channelDelegate.shouldAllowDeprecatedTLS(challenge: challenge, callback: callback)
            } else {
                callback.defaultBehaviour(nil)
            }
        }

        if windowId != nil, !windowCreated {
            windowBeforeCreatedCallbacks.append(runCallback)
        } else {
            runCallback()
        }
    }

    public func webViewDidClose(_ webView: WKWebView) {
        channelDelegate?.onCloseWindow()
    }

    public func webViewWebContentProcessDidTerminate(_ webView: WKWebView) {
        channelDelegate?.onWebContentProcessDidTerminate()
        DispatchQueue.main.asyncAfter(deadline: .now() + 0.5) { [weak self] in
            guard let self = self, !self.isDisposed else { return }
            self.reload()
        }
    }

    public func webView(
        _ webView: WKWebView,
        didCommit navigation: WKNavigation!
    ) {
        channelDelegate?.onPageCommitVisible(url: url?.absoluteString)
    }

    public func webView(
        _ webView: WKWebView,
        didReceiveServerRedirectForProvisionalNavigation navigation: WKNavigation!
    ) {
        channelDelegate?.onDidReceiveServerRedirectForProvisionalNavigation()
    }

    //    @available(iOS 13.0, *)
    //    public func webView(_ webView: WKWebView,
    //                        contextMenuConfigurationForElement elementInfo: WKContextMenuElementInfo,
    //                        completionHandler: @escaping (UIContextMenuConfiguration?) -> Void) {
    //        print("contextMenuConfigurationForElement")
    //        let actionProvider: UIContextMenuActionProvider = { _ in
    //            let editMenu = UIMenu(title: "Edit...", children: [
    //                UIAction(title: "Copy") { action in
    //
    //                },
    //                UIAction(title: "Duplicate") { action in
    //
    //                }
    //            ])
    //            return UIMenu(title: "Title", children: [
    //                UIAction(title: "Share") { action in
    //
    //                },
    //                editMenu
    //            ])
    //        }
    //        let contextMenuConfiguration = UIContextMenuConfiguration(identifier: nil, previewProvider: nil, actionProvider: actionProvider)
    //        //completionHandler(contextMenuConfiguration)
    //        completionHandler(nil)
    ////        onContextMenuConfigurationForElement(linkURL: elementInfo.linkURL?.absoluteString, result: nil/*{(result) -> Void in
    ////            if result is FlutterError {
    ////                print((result as! FlutterError).message ?? "")
    ////            }
    ////            else if (result as? NSObject) == FlutterMethodNotImplemented {
    ////                completionHandler(nil)
    ////            }
    ////            else {
    ////                var response: [String: Any]
    ////                if let r = result {
    ////                    response = r as! [String: Any]
    ////                    var action = response["action"] as? Int
    ////                    action = action != nil ? action : 0;
    ////                    switch action {
    ////                        case 0:
    ////                            break
    ////                        case 1:
    ////                            break
    ////                        default:
    ////                            completionHandler(nil)
    ////                    }
    ////                    return;
    ////                }
    ////                completionHandler(nil)
    ////            }
    ////        }*/)
    //    }
    ////
    //    @available(iOS 13.0, *)
    //    public func webView(_ webView: WKWebView,
    //                        contextMenuDidEndForElement elementInfo: WKContextMenuElementInfo) {
    //        print("contextMenuDidEndForElement")
    //        print(elementInfo)
    //        //onContextMenuDidEndForElement(linkURL: elementInfo.linkURL?.absoluteString)
    //    }
    //
    //    @available(iOS 13.0, *)
    //    public func webView(_ webView: WKWebView,
    //                        contextMenuForElement elementInfo: WKContextMenuElementInfo,
    //                        willCommitWithAnimator animator: UIContextMenuInteractionCommitAnimating) {
    //        print("willCommitWithAnimator")
    //        print(elementInfo)
    ////        onWillCommitWithAnimator(linkURL: elementInfo.linkURL?.absoluteString, result: nil/*{(result) -> Void in
    ////            if result is FlutterError {
    ////                print((result as! FlutterError).message ?? "")
    ////            }
    ////            else if (result as? NSObject) == FlutterMethodNotImplemented {
    ////
    ////            }
    ////            else {
    ////                var response: [String: Any]
    ////                if let r = result {
    ////                    response = r as! [String: Any]
    ////                    var action = response["action"] as? Int
    ////                    action = action != nil ? action : 0;
    //////                    switch action {
    //////                        case 0:
    //////                            break
    //////                        case 1:
    //////                            break
    //////                        default:
    //////
    //////                    }
    ////                    return;
    ////                }
    ////
    ////            }
    ////        }*/)
    //    }
    //
    //    @available(iOS 13.0, *)
    //    public func webView(_ webView: WKWebView,
    //                        contextMenuWillPresentForElement elementInfo: WKContextMenuElementInfo) {
    //        print("contextMenuWillPresentForElement")
    //        print(elementInfo.linkURL)
    //        //onContextMenuWillPresentForElement(linkURL: elementInfo.linkURL?.absoluteString)
    //    }

    /// Determines if the window notification is likely for a fullscreen
    /// video/media presentation. Uses heuristics based on public window
    /// properties rather than private class names to avoid App Store
    /// rejection under Guideline 2.5.1 (see
    /// pichillilorenzo/flutter_inappwebview#2754); ported from upstream
    /// v6.2.0-beta.3.
    ///
    /// The `windowLevel >= .normal` requirement also rejects the headless
    /// host window, which sits at level `normal - 1`
    /// (HeadlessWebViewContainer.swift), so a headless run can no longer
    /// surface as `onEnterFullscreen`.
    ///
    /// Known limitation, inherited from upstream: the visibility observers
    /// are registered with `object: nil`, so a qualifying window is only
    /// attributed to the shared `windowScene`, never to the WebView that
    /// presented it. When several webviews live in one scene, each of them
    /// fires `onEnterFullscreen` for another instance's fullscreen media
    /// and stays `inFullscreen` until that window hides. Attributing the
    /// window per-webview would need an iOS 16+ `fullscreenState != .none`
    /// gate on the notification-enter path, which has not been verified
    /// against the iframe-fullscreen fallback on device yet.
    private func isFullscreenMediaWindow(_ notificationObject: AnyObject?) -> Bool {
        guard let candidateWindow = notificationObject as? UIWindow else {
            return false
        }

        // First, check if this WebView is still in the view hierarchy and has a window
        guard let myWindow = self.window else {
            return false
        }

        // Check if the fullscreen window is in the same window scene as our WebView (iOS 13+)
        // This helps ensure the fullscreen event is related to our app/scene
        if #available(iOS 13.0, *) {
            if candidateWindow.windowScene != myWindow.windowScene {
                return false
            }
        }

        // The scene's screen, not UIScreen.main (deprecated since iOS 16 and
        // wrong in multi-scene / external-display setups): the candidate is
        // already guaranteed to share this WebView's windowScene.
        let screenBounds = myWindow.windowScene?.screen.bounds ?? UIScreen.main.bounds
        let windowFrame = candidateWindow.frame

        // Check if the window is full screen or close to it (allowing small margins)
        let isFullScreenSize = windowFrame.width >= screenBounds.width * 0.9 &&
                               windowFrame.height >= screenBounds.height * 0.9

        // Fullscreen video windows typically have an elevated window level
        let hasElevatedWindowLevel = candidateWindow.windowLevel >= .normal

        // Exclude obvious non-media windows by checking type description
        let windowTypeDescription = NSStringFromClass(type(of: candidateWindow))
        let isLikelySystemWindow = windowTypeDescription.contains("Keyboard") ||
                                   windowTypeDescription.contains("TextEffects") ||
                                   windowTypeDescription.contains("Alert") ||
                                   windowTypeDescription.contains("StatusBar") ||
                                   windowTypeDescription.contains("Accessibility")

        if isLikelySystemWindow {
            return false
        }

        // For a valid fullscreen from our WebView:
        // 1. Must be fullscreen size
        // 2. Must have elevated window level (typical for video fullscreen overlays)
        // 3. Should be in the same window scene
        return isFullScreenSize && hasElevatedWindowLevel
    }

    @objc func onEnterFullscreen(_ notification: Notification) {
        // Check if already in fullscreen to avoid double-firing
        // (both the fullscreenState KVO observer and the UIWindow notification
        // might trigger this)
        guard !inFullscreen else { return }

        if isFullscreenMediaWindow(notification.object as AnyObject?) {
            fullscreenWindow = notification.object as? UIWindow
            channelDelegate?.onEnterFullscreen()
            inFullscreen = true
        }
    }

    @objc func onExitFullscreen(_ notification: Notification) {
        // Check if not in fullscreen to avoid double-firing
        // (both the fullscreenState KVO observer and the UIWindow notification
        // might trigger this)
        guard inFullscreen else { return }

        // Check if this is the same window that entered fullscreen
        // or if it's a fullscreen-like media window being hidden
        let hiddenWindow = notification.object as? UIWindow
        let isTrackedFullscreenWindow = fullscreenWindow != nil && fullscreenWindow === hiddenWindow
        let isLikelyFullscreenExit = isTrackedFullscreenWindow || isFullscreenMediaWindow(notification.object as AnyObject?)

        if isLikelyFullscreenExit {
            fullscreenWindow = nil
            channelDelegate?.onExitFullscreen()
            inFullscreen = false
        }
    }

    //    public func onContextMenuConfigurationForElement(linkURL: String?, result: FlutterResult?) {
    //        let arguments: [String: Any?] = ["linkURL": linkURL]
    //        channel?.invokeMethod("onContextMenuConfigurationForElement", arguments: arguments, result: result)
    //    }
    //
    //    public func onContextMenuDidEndForElement(linkURL: String?) {
    //        let arguments: [String: Any?] = ["linkURL": linkURL]
    //        channel?.invokeMethod("onContextMenuDidEndForElement", arguments: arguments)
    //    }
    //
    //    public func onWillCommitWithAnimator(linkURL: String?, result: FlutterResult?) {
    //        let arguments: [String: Any?] = ["linkURL": linkURL]
    //        channel?.invokeMethod("onWillCommitWithAnimator", arguments: arguments, result: result)
    //    }
    //
    //    public func onContextMenuWillPresentForElement(linkURL: String?) {
    //        let arguments: [String: Any?] = ["linkURL": linkURL]
    //        channel?.invokeMethod("onContextMenuWillPresentForElement", arguments: arguments)
    //    }

    public func userContentController(
        _ userContentController: WKUserContentController, didReceive message: WKScriptMessage
    ) {
        guard let body = message.body as? [String: Any?] else {
            return
        }

        if ["consoleLog", "consoleDebug", "consoleError", "consoleInfo", "consoleWarn"].contains(
            message.name)
        {
            var messageLevel = 1
            switch message.name {
            case "consoleLog":
                messageLevel = 1
                break
            case "consoleDebug":
                // on Android, console.debug is TIP
                messageLevel = 0
                break
            case "consoleError":
                messageLevel = 3
                break
            case "consoleInfo":
                // on Android, console.info is LOG
                messageLevel = 1
                break
            case "consoleWarn":
                messageLevel = 2
                break
            default:
                messageLevel = 1
                break
            }
            let consoleMessage = body["message"] as? String ?? ""

            let _windowId = body["_windowId"] as? Int64
            var webView = self
            if let wId = _windowId,
                let webViewTransport = plugin?.inAppWebViewManager?.windowWebViews[wId]
            {
                webView = webViewTransport.webView
            }
            webView.channelDelegate?.onConsoleMessage(
                message: consoleMessage, messageLevel: messageLevel)
        } else if message.name == "callHandler", let handlerName = body["handlerName"] as? String {
            if handlerName == "onPrintRequest" {
                let settings = PrintJobSettings()
                settings.handledByClient = true
                if let printJobId = printCurrentPage(settings: settings) {
                    let callback = WebViewChannelDelegate.PrintRequestCallback()
                    callback.nonNullSuccess = { (handledByClient: Bool) in
                        return !handledByClient
                    }
                    callback.defaultBehaviour = { [weak self] (handledByClient: Bool?) in
                        if let printJob = self?.plugin?.printJobManager?.jobs[printJobId] {
                            printJob?.disposeNoDismiss()
                        }
                    }
                    callback.error = {
                        [weak callback] (code: String, message: String?, details: Any?) in
                        print(code + ", " + (message ?? ""))
                        callback?.defaultBehaviour(nil)
                    }
                    channelDelegate?.onPrintRequest(
                        url: url, printJobId: printJobId, callback: callback)
                }
                return
            }

            if handlerName == "PasskeyBridge" {
                // Issue #384: WebAuthn/passkey ceremonies are handled
                // natively (ASAuthorizationController), never round-tripped
                // to Dart. The bridge always RESOLVES the JS promise — the
                // shim converts {"ok": false, error: {name, message}} into
                // a DOMException so the WebAuthn error names survive.
                // window.open children share the opener's
                // userContentController, so their messages arrive here: the
                // _windowId the shim posts resolves the child webview whose
                // bridge owns the ceremony (same routing as the console
                // path above).
                let _windowId = body["_windowId"] as? Int64
                var webView = self
                if let wId = _windowId,
                    let webViewTransport = plugin?.inAppWebViewManager?.windowWebViews[wId]
                {
                    webView = webViewTransport.webView
                }
                let _callHandlerID = body["_callHandlerID"] as? Int64 ?? 0
                let args = body["args"] as? String ?? "[]"
                // Issue #446: sign the origin of the frame that actually
                // called the ceremony, not the origin AuthenticationServices
                // derives from the relying-party identifier. WebKit reports the
                // calling frame on the message itself, so the page cannot
                // substitute an origin of its own choosing.
                let caller = PasskeyCallerContext.from(
                    frameInfo: message.frameInfo, mainFrameURL: webView.url)
                // A disarmed child (passkeyBridgeEnabled = false or an
                // explicitly requested webAuthenticationSupport == NONE
                // withheld its bridge at creation) still inherits the
                // opener's shim through the shared userContentController, so
                // its ceremony arrives here against a nil bridge: resolve
                // the promise with NotAllowedError instead of leaving the
                // JS caller hanging forever.
                let resolvePasskeyResult: ([String: Any]) -> Void = { result in
                    let jsonData =
                        (try? JSONSerialization.data(withJSONObject: result))
                        ?? Data("{}".utf8)
                    let json = String(data: jsonData, encoding: .utf8) ?? "{}"
                    webView.evaluateJavaScript(
                        """
                        if(window.\(JAVASCRIPT_BRIDGE_NAME)[\(_callHandlerID)] != null) {
                            window.\(JAVASCRIPT_BRIDGE_NAME)[\(_callHandlerID)].resolve(\(json));
                            delete window.\(JAVASCRIPT_BRIDGE_NAME)[\(_callHandlerID)];
                        }
                        """, completionHandler: nil)
                }
                if let bridge = webView.passkeyBridge {
                    bridge.handleCall(
                        argsJson: args, caller: caller,
                        completion: resolvePasskeyResult)
                } else {
                    resolvePasskeyResult(
                        PasskeyBridge.errorResult(
                            name: "NotAllowedError",
                            message:
                                "The passkey bridge is not available for this webview (passkeyBridgeEnabled = false or webAuthenticationSupport == NONE)."
                        )
                    )
                }
                return
            }

            let _callHandlerID = body["_callHandlerID"] as? Int64 ?? 0
            let args = body["args"] as? String ?? ""

            let _windowId = body["_windowId"] as? Int64
            var webView = self
            if let wId = _windowId,
                let webViewTransport = plugin?.inAppWebViewManager?.windowWebViews[wId]
            {
                webView = webViewTransport.webView
            }

            let callback = WebViewChannelDelegate.CallJsHandlerCallback()
            callback.defaultBehaviour = { [weak self] (response: Any?) in
                var json = "null"
                if let r = response as? String {
                    json = r
                }

                self?.evaluateJavaScript(
                    """
                    if(window.\(JAVASCRIPT_BRIDGE_NAME)[\(_callHandlerID)] != null) {
                        window.\(JAVASCRIPT_BRIDGE_NAME)[\(_callHandlerID)].resolve(\(json));
                        delete window.\(JAVASCRIPT_BRIDGE_NAME)[\(_callHandlerID)];
                    }
                    """, completionHandler: nil)
            }
            callback.error = { [weak self] (code: String, message: String?, details: Any?) in
                let errorMessage = code + (message != nil ? ", " + (message ?? "") : "")
                print(errorMessage)

                // Properly escape errorMessage as a JSON string literal so that newlines,
                // backslashes, quotes, and control characters don't break the JS source.
                // Matches Android's JSONObject.quote() behavior (see JavaScriptBridgeInterface.java).
                let escapedError: String
                if let data = try? JSONSerialization.data(
                    withJSONObject: errorMessage, options: .fragmentsAllowed),
                    let jsonString = String(data: data, encoding: .utf8)
                {
                    escapedError = jsonString
                } else {
                    escapedError = "\"\(errorMessage)\""
                }

                self?.evaluateJavaScript(
                    """
                    if(window.\(JAVASCRIPT_BRIDGE_NAME)[\(_callHandlerID)] != null) {
                        window.\(JAVASCRIPT_BRIDGE_NAME)[\(_callHandlerID)].reject(new Error(\(escapedError)));
                        delete window.\(JAVASCRIPT_BRIDGE_NAME)[\(_callHandlerID)];
                    }
                    """, completionHandler: nil)
            }

            if let channelDelegate = webView.channelDelegate {
                channelDelegate.onCallJsHandler(
                    handlerName: handlerName, args: args, callback: callback)
            }
        } else if message.name == "onFindResultReceived",
            let findResult = body["findResult"] as? [String: Any],
            let activeMatchOrdinal = findResult["activeMatchOrdinal"] as? Int,
            let numberOfMatches = findResult["numberOfMatches"] as? Int,
            let isDoneCounting = findResult["isDoneCounting"] as? Bool
        {

            let _windowId = body["_windowId"] as? Int64
            var webView = self
            if let wId = _windowId,
                let webViewTransport = plugin?.inAppWebViewManager?.windowWebViews[wId]
            {
                webView = webViewTransport.webView
            }
            webView.findInteractionController?.channelDelegate?.onFindResultReceived(
                activeMatchOrdinal: activeMatchOrdinal, numberOfMatches: numberOfMatches,
                isDoneCounting: isDoneCounting)
            webView.channelDelegate?.onFindResultReceived(
                activeMatchOrdinal: activeMatchOrdinal, numberOfMatches: numberOfMatches,
                isDoneCounting: isDoneCounting)
        } else if message.name == "onCallAsyncJavaScriptResultBelowIOS14Received",
            let resultUuid = body["resultUuid"] as? String,
            let result = callAsyncJavaScriptBelowIOS14Results[resultUuid]
        {
            result([
                "value": body["value"],
                "error": body["error"],
            ])
            callAsyncJavaScriptBelowIOS14Results.removeValue(forKey: resultUuid)
        } else if message.name == "onWebMessagePortMessageReceived",
            let webMessageChannelId = body["webMessageChannelId"] as? String,
            let index = body["index"] as? Int64
        {
            var webMessage: WebMessage? = nil
            if let webMessageMap = body["message"] as? [String: Any?] {
                webMessage = WebMessage.fromMap(map: webMessageMap)
            }

            if let webMessageChannel = webMessageChannels[webMessageChannelId] {
                webMessageChannel.channelDelegate?.onMessage(index: index, message: webMessage)
            }
        } else if message.name == "onWebMessageListenerPostMessageReceived",
            let jsObjectName = body["jsObjectName"] as? String
        {
            var webMessage: WebMessage? = nil
            if let webMessageMap = body["message"] as? [String: Any?] {
                webMessage = WebMessage.fromMap(map: webMessageMap)
            }

            if let webMessageListener = webMessageListeners.first(
                where: ({ ($0.jsObjectName == jsObjectName) }))
            {
                let isMainFrame = message.frameInfo.isMainFrame

                var scheme: String? = nil
                var host: String? = nil
                var port: Int? = nil
                if #available(iOS 9.0, *) {
                    let sourceOrigin = message.frameInfo.securityOrigin
                    scheme = sourceOrigin.protocol
                    host = sourceOrigin.host
                    port = sourceOrigin.port
                } else if let url = message.frameInfo.request.url {
                    scheme = url.scheme
                    host = url.host
                    port = url.port
                }

                if !webMessageListener.isOriginAllowed(scheme: scheme, host: host, port: port) {
                    return
                }

                var sourceOrigin: URL? = nil
                if let scheme = scheme, !scheme.isEmpty, let host = host, !host.isEmpty {
                    sourceOrigin = URL(
                        string:
                            "\(scheme)://\(host)\(port != nil && port != 0 ? ":" + String(port!) : "")"
                    )
                }
                webMessageListener.channelDelegate?.onPostMessage(
                    message: webMessage, sourceOrigin: sourceOrigin, isMainFrame: isMainFrame)
            }
        }
    }

    public func scrollTo(x: Int, y: Int, animated: Bool) {
        scrollView.setContentOffset(CGPoint(x: x, y: y), animated: animated)
    }

    public func scrollBy(x: Int, y: Int, animated: Bool) {
        let newX = CGFloat(x) + scrollView.contentOffset.x
        let newY = CGFloat(y) + scrollView.contentOffset.y
        scrollView.setContentOffset(CGPoint(x: newX, y: newY), animated: animated)
    }

    public func pauseTimers() {
        if !isPausedTimers {
            isPausedTimers = true
            let script = "alert();"
            self.evaluateJavaScript(script, completionHandler: nil)
        }
    }

    public func resumeTimers() {
        if isPausedTimers {
            if let completionHandler = isPausedTimersCompletionHandler {
                self.isPausedTimersCompletionHandler = nil
                completionHandler()
            }
            isPausedTimers = false
        }
    }

    public func printCurrentPage(
        settings: PrintJobSettings? = nil,
        completionHandler: UIPrintInteractionController.CompletionHandler? = nil
    ) -> String? {
        var printJobId: String? = nil
        if let settings = settings, settings.handledByClient {
            printJobId = NSUUID().uuidString
        }

        let printController = UIPrintInteractionController.shared
        let printFormatter = self.viewPrintFormatter()
        if let settings = settings {
            if let margins = settings.margins {
                printFormatter.perPageContentInsets = margins
            }
            if let maximumContentHeight = settings.maximumContentHeight {
                printFormatter.maximumContentHeight = maximumContentHeight
            }
            if let maximumContentWidth = settings.maximumContentWidth {
                printFormatter.maximumContentWidth = maximumContentWidth
            }
        }
        printController.printFormatter = printFormatter

        printController.printInfo = UIPrintInfo(dictionary: nil)
        if let printInfo = printController.printInfo {
            printInfo.jobName =
                settings?.jobName ?? (title ?? url?.absoluteString ?? "") + " Document"
            if let settings = settings {
                if let orientationValue = settings.orientation,
                    let orientation = UIPrintInfo.Orientation.init(rawValue: orientationValue)
                {
                    printInfo.orientation = orientation
                }
                if let duplexModeValue = settings.duplexMode,
                    let duplexMode = UIPrintInfo.Duplex.init(rawValue: duplexModeValue)
                {
                    printInfo.duplex = duplexMode
                }
                if let outputTypeValue = settings.outputType,
                    let outputType = UIPrintInfo.OutputType.init(rawValue: outputTypeValue)
                {
                    printInfo.outputType = outputType
                }
            }
        }

        // initialize print renderer and set its formatter
        let printRenderer = CustomUIPrintPageRenderer(
            numberOfPage: settings?.numberOfPages,
            forceRenderingQuality: settings?.forceRenderingQuality)
        printRenderer.addPrintFormatter(printFormatter, startingAtPageAt: 0)
        if let settings = settings {
            if let footerHeight = settings.footerHeight {
                printRenderer.footerHeight = footerHeight
            }
            if let headerHeight = settings.headerHeight {
                printRenderer.headerHeight = headerHeight
            }
        }
        printController.printPageRenderer = printRenderer

        if let settings = settings {
            printController.showsNumberOfCopies = settings.showsNumberOfCopies
            printController.showsPaperSelectionForLoadedPapers =
                settings.showsPaperSelectionForLoadedPapers
            if #available(iOS 15.0, *) {
                printController.showsPaperOrientation = settings.showsPaperOrientation
            }
        }

        let animated = settings?.animated ?? true
        if let id = printJobId, let plugin = plugin {
            let printJob = PrintJobController(
                plugin: plugin, id: id, job: printController, settings: settings)
            plugin.printJobManager?.jobs[id] = printJob
            printJob.present(animated: animated, completionHandler: completionHandler)
        } else {
            printController.present(animated: animated, completionHandler: completionHandler)
        }

        return printJobId
    }

    public func getContentHeight() -> Int64 {
        return Int64(scrollView.contentSize.height)
    }

    public func getContentWidth() -> Int64 {
        return Int64(scrollView.contentSize.width)
    }

    public func zoomBy(zoomFactor: Float, animated: Bool) {
        let currentZoomScale = scrollView.zoomScale
        scrollView.setZoomScale(currentZoomScale * CGFloat(zoomFactor), animated: animated)
    }

    public func getOriginalUrl() -> URL? {
        return currentOriginalUrl
    }

    public func getZoomScale() -> Float {
        return Float(scrollView.zoomScale)
    }

    public func getSelectedText(completionHandler: @escaping (Any?, Error?) -> Void) {
        if configuration.preferences.javaScriptEnabled {
            evaluateJavaScript(
                PluginScriptsUtil.GET_SELECTED_TEXT_JS_SOURCE, completionHandler: completionHandler)
        } else {
            completionHandler(nil, nil)
        }
    }

    public func getHitTestResult(completionHandler: @escaping (HitTestResult) -> Void) {
        if configuration.preferences.javaScriptEnabled, let lastTouchLocation = lastTouchPoint {
            self.evaluateJavaScript(
                "window.\(JAVASCRIPT_BRIDGE_NAME)._findElementsAtPoint(\(lastTouchLocation.x),\(lastTouchLocation.y))",
                completionHandler: { (value, error) in
                    if error != nil {
                        print("getHitTestResult error: \(error?.localizedDescription ?? "")")
                        completionHandler(HitTestResult(type: .unknownType, extra: nil))
                    } else if let value = value as? [String: Any?] {
                        let hitTestResult = HitTestResult.fromMap(map: value)!
                        completionHandler(hitTestResult)
                    } else {
                        completionHandler(HitTestResult(type: .unknownType, extra: nil))
                    }
                })
        } else {
            completionHandler(HitTestResult(type: .unknownType, extra: nil))
        }
    }

    public func requestFocusNodeHref(completionHandler: @escaping ([String: Any?]?, Error?) -> Void)
    {
        if configuration.preferences.javaScriptEnabled {
            // add some delay to make it sure _lastAnchorOrImageTouched is updated
            DispatchQueue.main.asyncAfter(deadline: .now() + 0.15) {
                self.evaluateJavaScript(
                    "window.\(JAVASCRIPT_BRIDGE_NAME)._lastAnchorOrImageTouched",
                    completionHandler: { (value, error) in
                        let lastAnchorOrImageTouched = value as? [String: Any?]
                        completionHandler(lastAnchorOrImageTouched, error)
                    })
            }
        } else {
            completionHandler(nil, nil)
        }
    }

    public func requestImageRef(completionHandler: @escaping ([String: Any?]?, Error?) -> Void) {
        if configuration.preferences.javaScriptEnabled {
            // add some delay to make it sure _lastImageTouched is updated
            DispatchQueue.main.asyncAfter(deadline: .now() + 0.15) {
                self.evaluateJavaScript(
                    "window.\(JAVASCRIPT_BRIDGE_NAME)._lastImageTouched",
                    completionHandler: { (value, error) in
                        let lastImageTouched = value as? [String: Any?]
                        completionHandler(lastImageTouched, error)
                    })
            }
        } else {
            completionHandler(nil, nil)
        }
    }

    public func clearFocus() {
        self.scrollView.subviews.first?.resignFirstResponder()
    }

    public func getCertificate() -> SslCertificate? {
        guard let scheme = url?.scheme,
            scheme == "https",
            let host = url?.host,
            let sslCertificate = InAppWebView.sslCertificatesMap[host]
        else {
            return nil
        }
        return sslCertificate
    }

    public func isSecureContext(completionHandler: @escaping (_ isSecureContext: Bool) -> Void) {
        evaluateJavascript(source: "window.isSecureContext") { (isSecureContext) in
            if let isSecureContext = isSecureContext {
                completionHandler(isSecureContext as? Bool ?? false)
                return
            }
            completionHandler(false)
        }
    }

    public func canScrollVertically() -> Bool {
        return scrollView.contentSize.height > self.frame.height
    }

    public func canScrollHorizontally() -> Bool {
        return scrollView.contentSize.width > self.frame.width
    }

    public func enablePullToRefresh() {
        if let pullToRefreshControl = pullToRefreshControl {
            if #available(iOS 10.0, *) {
                scrollView.refreshControl = pullToRefreshControl
            } else {
                scrollView.addSubview(pullToRefreshControl)
            }
        }
    }

    public func disablePullToRefresh() {
        pullToRefreshControl?.removeFromSuperview()
        if #available(iOS 10.0, *) {
            scrollView.refreshControl = nil
        }
    }

    public func isPullToRefreshEnabled() -> Bool {
        if #available(iOS 10.0, *) {
            return scrollView.refreshControl != nil
        } else {
            return pullToRefreshControl?.superview != nil
        }
    }

    public func createWebMessageChannel(completionHandler: ((WebMessageChannel?) -> Void)? = nil)
        -> WebMessageChannel?
    {
        guard let plugin = plugin else {
            completionHandler?(nil)
            return nil
        }
        let id = NSUUID().uuidString
        let webMessageChannel = WebMessageChannel(plugin: plugin, id: id)
        webMessageChannel.initJsInstance(webView: self, completionHandler: completionHandler)
        webMessageChannels[id] = webMessageChannel

        return webMessageChannel
    }

    public func postWebMessage(
        message: WebMessage, targetOrigin: String, completionHandler: ((Any?) -> Void)? = nil
    ) throws {
        var portsString = "null"
        if let ports = message.ports {
            var portArrayString: [String] = []
            for port in ports {
                if port.isStarted {
                    throw NSError(domain: "Port is already started", code: 0)
                }
                if port.isClosed || port.isTransferred {
                    throw NSError(domain: "Port is already closed or transferred", code: 0)
                }
                port.isTransferred = true
                portArrayString.append(
                    "\(WEB_MESSAGE_CHANNELS_VARIABLE_NAME)['\(port.webMessageChannel!.id)'].\(port.name)"
                )
            }
            portsString = "[" + portArrayString.joined(separator: ", ") + "]"
        }

        let url = URL(string: targetOrigin)?.absoluteString ?? "*"
        let source = """
            (function() {
                window.postMessage(\(message.jsData), '\(url)', \(portsString));
            })();
            """
        evaluateJavascript(source: source, completionHandler: completionHandler)
        message.dispose()
    }

    public func addWebMessageListener(webMessageListener: WebMessageListener) throws {
        if webMessageListeners.map({ ($0.jsObjectName) }).contains(webMessageListener.jsObjectName)
        {
            throw NSError(
                domain: "jsObjectName \(webMessageListener.jsObjectName) was already added.",
                code: 0)
        }
        try webMessageListener.assertOriginRulesValid()
        webMessageListener.initJsInstance(webView: self)
        webMessageListeners.append(webMessageListener)
    }

    public func disposeWebMessageChannels() {
        for webMessageChannel in webMessageChannels.values {
            webMessageChannel.dispose()
        }
        webMessageChannels.removeAll()
    }

    // https://stackoverflow.com/a/58001395/4637638
    public override var inputAccessoryView: UIView? {
        return settings?.disableInputAccessoryView ?? false ? nil : super.inputAccessoryView
    }

    public func runWindowBeforeCreatedCallbacks() {
        let callbacks = windowBeforeCreatedCallbacks
        callbacks.forEach { (callback) in
            callback()
        }
        windowBeforeCreatedCallbacks.removeAll()
    }

    public func dispose() {
        guard !isDisposed else { return }

        // Issue #384: cancel any outstanding passkey ceremony so the
        // webview is not retained by a dangling ASAuthorizationController
        // (macOS #358 parity).
        passkeyBridge?.cancelCeremony()
        passkeyBridge = nil
        isDisposed = true

        channelDelegate?.dispose()
        channelDelegate = nil
        runWindowBeforeCreatedCallbacks()
        unobserve(self, forKeyPath: #keyPath(WKWebView.estimatedProgress))
        unobserve(self, forKeyPath: #keyPath(WKWebView.url))
        unobserve(self, forKeyPath: #keyPath(WKWebView.title))
        if #available(iOS 15.0, *) {
            unobserve(self, forKeyPath: #keyPath(WKWebView.cameraCaptureState))
            unobserve(self, forKeyPath: #keyPath(WKWebView.microphoneCaptureState))
        }
        if #available(iOS 16.0, *) {
            unobserve(self, forKeyPath: #keyPath(WKWebView.fullscreenState))
        }
        unobserve(scrollView, forKeyPath: #keyPath(UIScrollView.contentOffset))
        unobserve(scrollView, forKeyPath: #keyPath(UIScrollView.zoomScale))
        unobserve(scrollView, forKeyPath: #keyPath(UIScrollView.contentSize))
        resumeTimers()
        stopLoading()
        disposeWebMessageChannels()
        for webMessageListener in webMessageListeners {
            webMessageListener.dispose()
        }
        webMessageListeners.removeAll()
        interceptOnlyAsyncAjaxRequestsPluginScript = nil
        if windowId == nil {
            configuration.userContentController.removeAllPluginScriptMessageHandlers()
            configuration.userContentController.removeScriptMessageHandler(
                forName: "onCallAsyncJavaScriptResultBelowIOS14Received")
            configuration.userContentController.removeScriptMessageHandler(
                forName: "onWebMessagePortMessageReceived")
            configuration.userContentController.removeScriptMessageHandler(
                forName: "onWebMessageListenerPostMessageReceived")
            configuration.userContentController.removeAllUserScripts()
            if #available(iOS 11.0, *) {
                configuration.userContentController.removeAllContentRuleLists()
            }
        } else if let wId = windowId, plugin?.inAppWebViewManager?.windowWebViews[wId] != nil {
            plugin?.inAppWebViewManager?.windowWebViews.removeValue(forKey: wId)
        }
        configuration.userContentController.dispose(windowId: windowId)
        NotificationCenter.default.removeObserver(self)
        for imp in customIMPs {
            imp_removeBlock(imp)
        }
        longPressRecognizer.removeTarget(self, action: #selector(longPressGestureDetected))
        longPressRecognizer.delegate = nil
        scrollView.removeGestureRecognizer(longPressRecognizer)
        recognizerForDisablingContextMenuOnLinks.removeTarget(
            self, action: #selector(longPressGestureDetected))
        recognizerForDisablingContextMenuOnLinks.delegate = nil
        scrollView.removeGestureRecognizer(recognizerForDisablingContextMenuOnLinks)
        panGestureRecognizer.removeTarget(self, action: #selector(endDraggingDetected))
        panGestureRecognizer.delegate = nil
        scrollView.removeGestureRecognizer(panGestureRecognizer)
        disablePullToRefresh()
        pullToRefreshControl?.dispose()
        pullToRefreshControl = nil
        findInteractionController?.dispose()
        findInteractionController = nil
        uiDelegate = nil
        navigationDelegate = nil
        scrollView.delegate = nil
        isPausedTimersCompletionHandler = nil
        SharedLastTouchPointTimestamp.removeValue(forKey: self)
        callAsyncJavaScriptBelowIOS14Results.removeAll()
        plugin = nil
    }

    deinit {
        dispose()
    }
}
