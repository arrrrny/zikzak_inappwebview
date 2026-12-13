import Cocoa
import CryptoKit
import FlutterMacOS
import UniformTypeIdentifiers
import WebKit
import os

/// Maps a stable identifier string into a stable `UUID` for
/// `WKWebsiteDataStore(forIdentifier:)`. Accepts three input shapes so the
/// same Dart field can be fed either a raw UUID string, a stable profile
/// name, or the 64-char SHA-256 hex the forklift caller used to send
/// (derived from a profile dir's canonical path). All three are
/// deterministic — the same identifier always yields the same on-disk
/// store, which is what makes a per-account session survive app relaunch.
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
    // branch is always available when the iOS 17+/macOS 14+ persistent
    // store path runs.
    if #available(macOS 10.15, *) {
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

/// The message to report for a failed JavaScript evaluation (#373).
///
/// WebKit raises `WKErrorJavaScriptExceptionOccurred` for every thrown JS
/// exception, and its `localizedDescription` is the generic "A JavaScript
/// exception occurred" — the exception text lives in the error's `userInfo`.
/// Both evaluation arms (`evaluateJavascript` and `callAsyncJavaScript`) share
/// this derivation so they cannot drift, and every term is coerced so a
/// non-`String` value never crosses the channel raw.
private func javaScriptExceptionMessage(_ error: Error) -> String {
    let nsError = error as NSError
    let userInfo = nsError.userInfo
    return
        userInfo["WKJavaScriptExceptionMessage"] as? String
        ?? userInfo["NSLocalizedDescription"] as? String
        ?? nsError.localizedDescription
}

/// The error code a failed createPdf answers with (#431,
/// zuraffa_browser#970): the Dart consumer (zuraffa_browser's createPdf seam)
/// branches on it to escalate the native failure as a typed PDF export error.
private let createPdfFailedCode = "createPdfFailed"

/// Builds the `FlutterError` a failed `evaluateJavascript` reports (#373).
///
/// The message is the JS exception text (see `javaScriptExceptionMessage`),
/// and `details` carries the location WebKit reports, so a Dart caller can
/// bisect a failing evaluation. The values are coerced so a WebKit shape
/// change degrades to a missing key instead of a channel-encoder surprise. A
/// failure that carries none of those keys (a transport-level error) keeps the
/// previous shape: the localized description with `details: nil`.
private func javaScriptExceptionError(_ error: Error) -> FlutterError {
    let nsError = error as NSError
    let userInfo = nsError.userInfo
    let message = javaScriptExceptionMessage(error)

    var details: [String: Any] = [:]
    if let line = userInfo["WKJavaScriptExceptionLineNumber"] as? Int {
        details["WKJavaScriptExceptionLineNumber"] = line
    }
    if let column = userInfo["WKJavaScriptExceptionColumnNumber"] as? Int {
        details["WKJavaScriptExceptionColumnNumber"] = column
    }
    let rawSourceURL = userInfo["WKJavaScriptExceptionSourceURL"]
    var sourceURL = rawSourceURL as? URL
    if sourceURL == nil, let urlString = rawSourceURL as? String {
        sourceURL = URL(string: urlString)
    }
    if let sourceURL = sourceURL {
        details["WKJavaScriptExceptionSourceURL"] = sourceURL.absoluteString
    }

    return FlutterError(
        code: "InAppWebView", message: message, details: details.isEmpty ? nil : details)
}

public class InAppWebView: WKWebView, WKNavigationDelegate, WKScriptMessageHandler, WKScriptMessageHandlerWithReply, DefensivelyDeserializedScriptMessageHandling, WKUIDelegate, NSMenuDelegate, WKDownloadDelegate {
    var channel: FlutterMethodChannel!
    var registrar: FlutterPluginRegistrar? = nil
    var plugin: InAppWebViewFlutterPlugin?
    private var findInteractionChannel: FlutterMethodChannel!
    private var searchText: String?
    private var isDisposed = false
    public var settings: InAppWebViewSettings?
    var contextMenu: [String: Any]?
    var contextMenuIsShowing = false

    /// Set by the WKUIDelegate when returning `nil` from
    /// `webView(_:contextMenuForElement:willDisplayWithHighlight:)` in the
    /// cases where we want to actually suppress the menu (not let WebKit
    /// show its default NSMenu). Consumed by `willOpenMenu(_:with:)`, which
    /// cancels tracking on the upcoming default menu.
    ///
    /// Currently set when `hideDefaultSystemContextMenuItems == true` and no
    /// custom menu items are present (the only case where the setting is
    /// observable on macOS — when custom items exist they already *replace*
    /// the default menu, so there's nothing to hide).
    var suppressDefaultMenuNext = false
    /// Retains ContextMenuItemTarget objects for the lifetime of the currently
    /// displayed menu so NSMenuItem targets are not deallocated before click.
    var contextMenuItemTargets: [ContextMenuItemTarget] = []

    private static var sslCertificatesMap: [String: SslCertificate] = [:]
    private static var credentialsProposed: [URLCredential] = []

    /// Issue #480: payloads at or above this size are routed through
    /// `loadHTMLString` instead of `load(_:mimeType:characterEncodingName:baseURL:)`
    /// (loadData), which renders a blank page for large in-memory data
    /// (~575 KB text/html, zuraffa_browser#1215).
    private static let largeInitialDataThreshold = 256 * 1024

    var channelDelegate: WebViewChannelDelegate?

    /// Issue #358: native WebAuthn/passkey bridge. The injected PasskeysJS
    /// shim forwards `navigator.credentials.create/get` (publicKey options
    /// only) here over the `callHandler` channel; this drives the ceremony
    /// through `ASAuthorizationController`, bypassing WebKit's broken
    /// in-page mediation (zuraffa_browser#278).
    var passkeyBridge: PasskeyBridge?

    /// Issue #478: native Web Notifications bridge, keyed by the originating
    /// origin. The injected NotificationsJS shim forwards
    /// `Notification.requestPermission()` / `new Notification(...)` here over
    /// the `callHandler` channel; this delivers through
    /// `UNUserNotificationCenter` and routes taps back via `onNotificationTap`.
    var notificationBridges: [String: NotificationBridge] = [:]

    /// Issue #384 B2: the arming decision from the creation-time settings
    /// (passkeyBridgeEnabled, explicit webAuthenticationSupport NONE). The
    /// shim injection in prepareAndAddUserScripts gates on the same flag.
    var passkeysBridgeArmed = true

    // MARK: - Issue #197 state (method-channel parity with iOS)

    /// Active `WebMessageChannel` instances, keyed by id. Populated by
    /// `createWebMessageChannel`; the Dart side holds the matching id.
    var webMessageChannels: [String: WebMessageChannel] = [:]

    /// Active `WebMessageListener` instances, keyed by id.
    var webMessageListeners: [String: WebMessageListener] = [:]

    /// `pauseTimers` / `resumeTimers` use the same alert()-based hack the iOS
    /// port uses (WebKit has no public "pause JS timers" API).
    private var isPausedTimers = false
    private var isPausedTimersCompletionHandler: (() -> Void)?

    // MARK: - WebContent readiness gate (first-load race, issue #197)
    //
    // A navigation issued while the WKWebView WebContent XPC process is still
    // booting is silently dropped (no didStart/didFinish/didFail — the
    // navigation simply never happens). HeadlessInAppWebViewManager arms an
    // equivalent gate via evaluateJavaScript("true"), whose completion is the
    // exact "process ready" signal (evaluateJavaScript is queued until the
    // WebContent process is fully up). Mirror that here so a loadData/loadUrl/
    // loadFile/postUrl issued from onWebViewCreated is queued and fired once
    // the process can actually accept a navigation.
    private var isWebContentReady = false
    private var pendingFirstLoad: (() -> Void)?

    /// Last right-click location in view coordinates. macOS has no long-press
    /// gesture; right-click is the closest equivalent and is what we use to
    /// fire `onLongPressHitTestResult` and back `getHitTestResult`.
    private var lastRightClickPoint: NSPoint?

    /// User scripts added via the Dart `addUserScript` API. WKUserContentController
    /// has no group concept and no single-script removal, so we track the
    /// `(groupName, WKUserScript)` list here and rebuild the controller on
    /// removal. Mirrors the iOS `userOnlyScripts` OrderedSet.
    private var userOnlyScripts: [UserScript] = []

    /// The scripts the plugin itself injects at creation time (console bridge,
    /// JS bridge, passkeys shim, print, find-interaction, web messages).
    ///
    /// WKUserContentController exposes its script list read-only, so a rebuild
    /// after a removal has to re-add these from a list we keep ourselves —
    /// `rebuildUserOnlyScripts()` re-adds THIS list and then
    /// `userOnlyScripts`. Without it a `removeUserScriptsByGroupName` (the
    /// time-zone switch's live push) silently dropped the bridge, the passkeys
    /// shim, print and find-interaction along with the removed group.
    private var pluginUserScripts: [WKUserScript] = []

    /// Tracked for `onZoomScaleChanged` KVO (macOS `pageZoom`, macOS 11+).
    private var lastPageZoom: CGFloat = 1.0

    /// Tracked for `onScrollChanged` / `onOverScrolled` (debounced via JS).
    private var lastScrollX: Int = 0
    private var lastScrollY: Int = 0

    ///Auto-incrementing id counter for popup webviews created by
    ///[createWebViewWith].
    public static var windowIdCount: Int64 = 0

    ///Registry of popup webviews waiting to be reparented into a Flutter
    ///platform view (keyed by [windowId]).
    public static var windowWebViews: [Int64: InAppWebView] = [:]

    ///Registry of pending close events for popups that closed before their
    ///channel was bound (keyed by [windowId]).
    public static var pendingCloseEvents: Set<Int64> = []

    ///The popup window id assigned by [createWebViewWith], `nil` for the
    ///main (non-popup) webview.
    public var windowId: Int64?

    ///The off-screen window hosting a popup webview before it is reparented
    ///into a Flutter platform view.
    public var popupWindow: NSWindow?

    ///True when this WebView is hosted inside a `HeadlessInAppWebView`'s
    ///off-screen window. Used to make that window visible to the window server
    ///transiently during `takeSnapshot`, which otherwise returns `nil` for a
    ///view that was never shown (no backing store). Never set for a normal
    ///on-screen `InAppWebView`, so the real app window is never touched.
    public var isHeadlessOffscreen: Bool = false

    ///The opener webview that created this popup (via [createWebViewWith]),
    ///`nil` for main (non-popup) webviews.
    public weak var opener: InAppWebView?

    init(
        registrar: FlutterPluginRegistrar, viewId: Any, arguments: Any?, channelName: String? = nil, plugin: InAppWebViewFlutterPlugin? = nil, deferInitialLoad: Bool = false
    ) {
        let configuration = WKWebViewConfiguration()
        let userContentController = WKUserContentController()
        configuration.userContentController = userContentController
        // Issue #384 B2: set inside the creation-map scope below (a property
        // write would touch self before super.init), consumed after it.
        var passkeysGateResult = true

        // Per-WebView data-store isolation MUST be configured on the
        // WKWebViewConfiguration BEFORE the WKWebView is created — the
        // configuration is immutable afterwards. `incognito` gives this
        // WebView its own `nonPersistent()` store so concurrent accounts
        // (e.g. multiple logged-in sessions) do not share one cookie jar.
        // The later `setSettings` attempt to set `websiteDataStore` is a
        // no-op post-init and must not be relied upon (see the
        // macos-ios-per-instance-datastore / multi-account-cookies-bleed
        // assessments).
        if let args = arguments as? [String: Any] {
            let settingsMap =
                (args["initialSettings"] as? [String: Any?])
                ?? (args["settings"] as? [String: Any?])
            // Element fullscreen (issue #502): WKWebView copies its
            // configuration at init, so this preference can only be applied
            // here, before super.init. The Dart-facing default is true;
            // without this write WebKit's own default (false) silently
            // disables the Fullscreen API in every macOS WKWebView. iOS
            // applies the same flag at creation. Applied outside the settings
            // unwrap: `initialSettings` is optional on the Dart widget and the
            // platform view forwards null for it, yet the Dart-facing default
            // still has to reach WKPreferences. `isElementFullscreenEnabled`
            // is macOS 12.3+ (the package floor is 12.0).
            if #available(macOS 12.3, *) {
                var elementFullscreen = true
                if let settingsMap = settingsMap,
                   let requestedValue =
                       settingsMap["isElementFullscreenEnabled"],
                   let requested = requestedValue as? Bool {
                    elementFullscreen = requested
                }
                configuration.preferences.isElementFullscreenEnabled =
                    elementFullscreen
            }
            if let settingsMap = settingsMap {
                // Persistent, per-account data store keyed by a stable
                // identifier (derived from `userDataDir` on the Dart side as a
                // 64-char SHA-256 hex string, mapped to a UUID here). WebKit
                // keys the on-disk store by that UUID, so cookies/storage stay
                // isolated per account AND survive app relaunch — the behaviour
                // forklift's Cloaked Chrome profiles relied on. Requires
                // macOS 14.0+, hence the availability guard; older runtimes
                // fall back to the shared store.
                if #available(macOS 14.0, *),
                   let id = settingsMap["persistentStoreIdentifier"] as? String,
                   !id.isEmpty,
                   let uuid = persistentUUID(from: id) {
                    let store = WKWebsiteDataStore(forIdentifier: uuid)
                    // Apply the per-profile proxy (if any) to this custom
                    // data store — the Dart ProxyController sets it on the
                    // default store, but WebViews with a persistent identifier
                    // use a custom store that misses the proxy otherwise.
                    ProxyManager.applyProxy(forIdentifier: id, to: store)
                    configuration.websiteDataStore = store
                } else if let incognito = settingsMap["incognito"] as? Bool,
                          incognito {
                    configuration.websiteDataStore = WKWebsiteDataStore.nonPersistent()
                }
                // FOR_BROWSER (2) has no macOS surface to apply to:
                // WKWebViewConfiguration exposes no public
                // webAuthenticationSupport on any macOS SDK, and the private
                // WKWebViewWebAuthenticationSupport the FOR_APP path reaches
                // through KVC carries only boundKeychainForPasskeys — the
                // app-bound model. macOS runs a passkey ceremony only for a
                // relying party the host app holds a validated
                // com.apple.developer.associated-domains (webcredentials) entry
                // for, so no implementation can honor this value. Report the
                // request instead of dropping it silently, matching the
                // creation-time warning this setting already emits in
                // setSettings. Deliberately outside the macOS 13.3 availability
                // block below: the value is unsupported on every macOS version,
                // so an older OS must report it too (issue #351).
                if let webAuthnSupport = settingsMap["webAuthenticationSupport"] as? Int,
                   webAuthnSupport == 2 {  // FOR_BROWSER
                    // Issue #384 B1: since #359 the injected shim + native
                    // PasskeyBridge bypass WebKit's mediation entirely, so
                    // the old Associated Domains / AASA guidance pointed
                    // integrators at a dead end. FOR_BROWSER stays
                    // diagnostic: report the request and the actual stance.
                    print(
                        "webAuthenticationSupport=FOR_BROWSER was requested but macOS does not expose it (WKWebViewConfiguration has no webAuthenticationSupport); the value was not applied. In-page ceremonies ride the unconditional #358 bridge regardless; this setting is diagnostic-only on macOS."
                    )
                }
                // WebAuthn / passkey support (issue #272).
                // Mirrors the iOS KVC wiring (PR #131).
                // Must be set before super.init because the configuration is
                // immutable afterwards.
                if #available(macOS 13.3, *) {
                    if let webAuthnSupport = settingsMap["webAuthenticationSupport"] as? Int,
                       webAuthnSupport == 1 {  // FOR_APP
                        let selector = Selector(("webAuthenticationSupport"))
                        if configuration.responds(to: selector),
                           let webAuthSupport = configuration.perform(selector)?.takeUnretainedValue()
                               as? NSObject
                        {
                            // Guard the inner key as well: setValue(_:forKey:) raises
                            // an uncatchable NSUnknownKeyException when the key is
                            // missing, which would crash the app on an unexpected
                            // SDK state.
                            if webAuthSupport.responds(to: Selector(("boundKeychainForPasskeys"))) {
                                webAuthSupport.setValue(true, forKey: "boundKeychainForPasskeys")
                            }
                        } else {
                            // FOR_APP is inert wherever WebKit exposes no such
                            // key, which is every current macOS — the KVC write
                            // above never runs. Surface it instead of dropping
                            // it silently, so a caller can tell an inert
                            // setting from an unset one (issue #351).
                            print(
                                "webAuthenticationSupport=FOR_APP was requested but this macOS version's WebKit does not expose WKWebViewConfiguration.webAuthenticationSupport; the value was not applied."
                            )
                        }
                    }
                } else if let webAuthnSupport = settingsMap["webAuthenticationSupport"] as? Int,
                          webAuthnSupport == 1 {  // FOR_APP
                    // macOS 13.2 and older sit below the availability gate, so
                    // the else inside it never runs there — without this arm a
                    // requested FOR_APP is still dropped without a word
                    // (issue #351).
                    print(
                        "webAuthenticationSupport=FOR_APP was requested but macOS 13.2 or older does not expose WKWebViewConfiguration.webAuthenticationSupport; the value was not applied."
                    )
                }

                // Issue #384 B2: consumer opt-out. passkeyBridgeEnabled
                // defaults to true — an unset value stays armed, preserving
                // the 6.2.2 always-on behavior. An explicitly requested
                // webAuthenticationSupport NONE also disarms: the raw
                // creation-time map only carries the key when the consumer
                // actually set it, so the unset default never disarms.
                let passkeysArmed = (settingsMap["passkeyBridgeEnabled"] as? Bool ?? true)
                    && (settingsMap["webAuthenticationSupport"] as? Int != 0)
                passkeysGateResult = passkeysArmed
            }
        }

        self.registrar = registrar
        super.init(frame: .zero, configuration: configuration)
        // Bug #331 belt-and-braces (macOS parity, issue #337): pin the root
        // clip at construction time, independently of the on-screen setup
        // path in FlutterWebViewController. FlutterWebViewController re-asserts
        // it on every platform-view path; this guarantees the root view is
        // clipped from the moment it exists even if a future construction
        // path skips the controller. wantsLayer forces the backing layer to
        // exist now so the pin cannot be a silent no-op on a view that is
        // not yet in a layer-backed hierarchy.
        self.wantsLayer = true
        // Issue #384 B2: the bridge exists only behind the arming gate
        // computed from the raw creation-time map above (passkeyBridgeEnabled,
        // explicit webAuthenticationSupport NONE). Headless webviews are
        // failed fast natively by PasskeyBridge at ceremony time.
        passkeysBridgeArmed = passkeysGateResult
        if passkeysGateResult {
            self.passkeyBridge = PasskeyBridge(webView: self)
        }
        self.layer?.masksToBounds = true
        self.plugin = plugin
        self.autoresizingMask = [.width, .height]
        self.navigationDelegate = self
        self.uiDelegate = self

        userContentController.add(WeakScriptMessageHandler(delegate: self), name: "consoleHandler")
        userContentController.add(
            WeakScriptMessageHandler(delegate: self), name: "onFindResultReceived")
        userContentController.add(
            WeakScriptMessageHandler(delegate: self), name: "callHandler")
        // WebMessage (issue #197): port + listener message handlers.
        userContentController.add(
            WeakScriptMessageHandler(delegate: self), name: "onWebMessagePortMessageReceived")
        userContentController.add(
            WeakScriptMessageHandler(delegate: self), name: "onWebMessageListenerPostMessageReceived")
        // Scroll / content-size events (issue #197): posted from JS.
        userContentController.add(
            WeakScriptMessageHandler(delegate: self), name: "onScrollChangedReceived")
        // Frame-correct passkey replies (issue #446 follow-up): the reply-
        // capable handler routes its answer to the frame that sent the
        // message, so a ceremony running in a cross-origin iframe (App Store
        // Connect's idmsa.apple.com widget) actually receives its
        // completion. The legacy callHandler reply is a main-frame
        // evaluateJavaScript that can never reach an iframe's promise.
        //
        // The WithReply-only `addScriptMessageHandler(_:contentWorld:name:)`
        // overload MUST be used: the `add(_:contentWorld:name:)` overload
        // registers a plain WKScriptMessageHandler, under which postMessage
        // resolves `undefined` without ever reaching the reply delegate.
        if #available(macOS 12.0, *) {
            userContentController.addScriptMessageHandler(
                WeakReplyScriptMessageHandler(delegate: self), contentWorld: .page,
                name: "PasskeyBridge")
        }

        let consoleOverrideScript = """
            (function() {
                var originalLog = console.log;
                var originalDebug = console.debug;
                var originalInfo = console.info;
                var originalWarn = console.warn;
                var originalError = console.error;

                // Sanitize non-cloneable objects (DOMException, etc.) to
                // prevent WebKit SIGSEGV in CloneDeserializer (#309, #312).
                // WebKit's SerializedScriptValue crashes on certain native
                // objects; converting them to strings before postMessage
                // keeps the bridge safe.
                function sanitizeForBridge(obj) {
                    if (obj === null || obj === undefined) return obj;
                    var t = typeof obj;
                    if (t === 'string' || t === 'number' || t === 'boolean') return obj;
                    if (t === 'function') return '[Function]';
                    if (t === 'symbol') return obj.toString();
                    if (obj instanceof Error) return obj.toString();
                    if (obj instanceof DOMException) return obj.toString();
                    if (obj instanceof RegExp) return obj.toString();
                    if (obj instanceof Date) return obj.toISOString();
                    if (typeof Promise !== 'undefined' && obj instanceof Promise) return '[Promise]';
                    if (typeof WeakMap !== 'undefined' && obj instanceof WeakMap) return '[WeakMap]';
                    if (typeof WeakSet !== 'undefined' && obj instanceof WeakSet) return '[WeakSet]';
                    if (Array.isArray(obj)) return obj.map(sanitizeForBridge);
                    if (t === 'object') {
                        try {
                            var sanitized = {};
                            var keys = Object.keys(obj);
                            for (var i = 0; i < keys.length; i++) {
                                try { sanitized[keys[i]] = sanitizeForBridge(obj[keys[i]]); } catch(_) {}
                            }
                            return sanitized;
                        } catch(_) { return String(obj); }
                    }
                    return String(obj);
                }

                function log(level, message) {
                    window.webkit.messageHandlers.consoleHandler.postMessage({
                        "message": sanitizeForBridge(message),
                        "messageLevel": level
                    });
                }
                console.log = function(message) { log("LOG", message); if (originalLog) originalLog.call(console, message); };
                console.debug = function(message) { log("DEBUG", message); if (originalDebug) originalDebug.call(console, message); };
                console.info = function(message) { log("INFO", message); if (originalInfo) originalInfo.call(console, message); };
                console.warn = function(message) { log("WARNING", message); if (originalWarn) originalWarn.call(console, message); };
                console.error = function(message) { log("ERROR", message); if (originalError) originalError.call(console, message); };
            })();
            """
        // Only inject the console override when consoleLogEnabled is true
        // (default). Setting it to false stops all console.log/error/warn
        // forwarding to Dart, reducing bridge traffic and eliminating the
        // WebKit SIGSEGV vector on non-cloneable objects (#309, #312).
        if settings?.consoleLogEnabled ?? true {
            let userScript = WKUserScript(
                source: consoleOverrideScript, injectionTime: .atDocumentStart, forMainFrameOnly: false)
            addPluginUserScript(userScript)
        }

        let bridgeScript = WKUserScript(
            source: JAVASCRIPT_BRIDGE_JS_SOURCE, injectionTime: .atDocumentStart,
            forMainFrameOnly: false)
        addPluginUserScript(bridgeScript)

        // Issue #358: WebAuthn/passkey shim. Injected in every frame at
        // document start, right after the JS bridge it calls through.
        // Popup webviews share this configuration, so they get the shim
        // too; headless webviews are failed fast natively by PasskeyBridge
        // (isHeadlessOffscreen) rather than by withholding the shim, which
        // cannot be decided here (the flag is set post-init).
        // Issue #384 B2: withheld when the consumer opted out or explicitly
        // requested webAuthenticationSupport NONE — the same passkeysArmed
        // gate that created the bridge in init.
        if passkeysBridgeArmed {
            let passkeysScript = WKUserScript(
                source: PASSKEYS_JS_SOURCE, injectionTime: .atDocumentStart,
                forMainFrameOnly: false)
            addPluginUserScript(passkeysScript)
        }

        // Issue #478: Web Notifications shim. Injected in every frame at
        // document start, right after the JS bridge it calls through, so a
        // page's `Notification.requestPermission()` / `new Notification(...)`
        // reach the native NotificationBridge (UNUserNotificationCenter).
        let notificationsScript = WKUserScript(
            source: NOTIFICATIONS_JS_SOURCE, injectionTime: .atDocumentStart,
            forMainFrameOnly: false)
        addPluginUserScript(notificationsScript)

        let printScript = WKUserScript(
            source: PRINT_JS_SOURCE, injectionTime: .atDocumentStart, forMainFrameOnly: true)
        addPluginUserScript(printScript)

        let findInteractionUserScript = WKUserScript(
            source: FIND_TEXT_HIGHLIGHT_JS_SOURCE, injectionTime: .atDocumentStart,
            forMainFrameOnly: true)
        addPluginUserScript(findInteractionUserScript)

        // WebMessage listener constructor + origin-matching helpers (#197).
        let webMessageListenerScript = WKUserScript(
            source: WEB_MESSAGE_LISTENER_JS_SOURCE, injectionTime: .atDocumentStart,
            forMainFrameOnly: false)
        addPluginUserScript(webMessageListenerScript)

        // Initialise the in-page webMessageChannels map + scroll/content-size
        // observers. The scroll observer is debounced via requestAnimationFrame
        // so we don't flood the native channel on momentum scroll.
        let webMessageInitScript = WKUserScript(
            source: """
            window.\(JAVASCRIPT_BRIDGE_NAME)._webMessageChannels = {};
            (function() {
                var pending = false;
                function postScroll() {
                    if (pending) return;
                    pending = true;
                    requestAnimationFrame(function() {
                        pending = false;
                        try {
                            window.webkit.messageHandlers.onScrollChangedReceived.postMessage({
                                "x": window.scrollX || window.pageXOffset || 0,
                                "y": window.scrollY || window.pageYOffset || 0,
                                "contentWidth": document.documentElement.scrollWidth || document.body.scrollWidth || 0,
                                "contentHeight": document.documentElement.scrollHeight || document.body.scrollHeight || 0,
                                "viewportWidth": window.innerWidth,
                                "viewportHeight": window.innerHeight
                            });
                        } catch (e) {}
                    });
                }
                window.addEventListener("scroll", postScroll, {passive: true});
                window.addEventListener("resize", postScroll, {passive: true});
                if (typeof ResizeObserver !== "undefined") {
                    try {
                        new ResizeObserver(postScroll).observe(document.documentElement);
                    } catch (e) {}
                }
            })();
            """,
            injectionTime: .atDocumentStart, forMainFrameOnly: false)
        addPluginUserScript(webMessageInitScript)

        bindChannels(registrar: registrar, viewId: viewId, channelName: channelName)

        // Arm the WebContent readiness gate: a load issued while the WebContent
        // XPC process is still booting is silently dropped, so any load that
        // arrives before the gate opens (here, or from onWebViewCreated) is
        // queued and fired once evaluateJavaScript("true") completes.
        armWebContentReadinessGate()

        if let args = arguments as? [String: Any] {
            // The initial load is normally fired here, synchronously during
            // construction. Headless webviews pass deferInitialLoad: true so
            // the HeadlessInAppWebViewManager can arm its readiness gate
            // BEFORE the first navigation is issued (see makeInitialLoad).
            if !deferInitialLoad {
                // The whole initial load is dispatched through the shared
                // makeInitialLoad, so the GUI path cannot drop an input kind
                // the headless path handles (#425 was exactly that drift for
                // initialData; the reviewer flagged the identical gap one kind
                // over for initialFile). makeInitialLoad carries the #338
                // content-rule gate itself; the #197 WebContent readiness gate
                // wraps the dispatch here, matching the headless manager's
                // readiness ping + makeInitialLoad order.
                debugLog("INITIAL_LOAD_DISPATCH")
                self.performLoad { [weak self] in
                    self?.makeInitialLoad(params: args)
                }
            }

            // The widget sends "initialSettings"; accept "settings" too for
            // backward compatibility.
            let settingsMap =
                (args["initialSettings"] as? [String: Any?])
                ?? (args["settings"] as? [String: Any?])
            if let settingsMap = settingsMap {
                let newSettings = InAppWebViewSettings()
                let _ = newSettings.parse(settings: settingsMap)
                self.setSettings(
                    newSettings: newSettings, newSettingsMap: settingsMap as! [String: Any])
            }

            if let initialUserScripts = args["initialUserScripts"] as? [[String: Any]] {
                for scriptMap in initialUserScripts {
                    if let userScript = UserScript.fromMap(map: scriptMap) {
                        configuration.userContentController.addUserScript(userScript)
                        self.userOnlyScripts.append(userScript)
                    }
                }
            }

            if let contextMenu = args["contextMenu"] as? [String: Any] {
                self.contextMenu = contextMenu
            }
        }

        self.addObserver(self, forKeyPath: #keyPath(WKWebView.estimatedProgress), options: .new, context: nil)
        self.addObserver(self, forKeyPath: #keyPath(WKWebView.url), options: .new, context: nil)
        self.addObserver(self, forKeyPath: #keyPath(WKWebView.title), options: .new, context: nil)
        // onZoomScaleChanged (#197): pageZoom is macOS 11+, floor is macOS 12.
        self.addObserver(self, forKeyPath: #keyPath(WKWebView.pageZoom), options: .new, context: nil)
    }

    /// Serial queue that reads and delivers dropped files one drop at a time.
    /// A payload is held several times over on its way to the page (raw `Data`,
    /// base64, JSON, the interpolated script, and again in the page), so
    /// concurrent drops must not multiply the peak (issue #507 review).
    static let fileDropQueue = DispatchQueue(
        label: "wtf.zikzak.inappwebview.file-drop", qos: .userInitiated)

    /// Raw-byte budget for one file drop. Each file crosses the bridge several
    /// times (raw `Data`, base64, JSON, the interpolated script, then the page's
    /// binary string, `Uint8Array` and `File`), so an unbounded drop can balloon
    /// into multi-GB allocations. Files past the budget are skipped and named
    /// to the page (issue #507 review).
    static let maxFileDropBytes = 32 * 1024 * 1024

    /// The JSON text of `value`, encoded as a JavaScript string literal.
    /// Interpolating the bare JSON text into the page's `JSON.parse(...)` call
    /// produces an object/array literal, and `JSON.parse` rejects its
    /// `[object Object]` coercion; the Node harness caught every drop failing
    /// that way.
    static func jsonStringLiteral(_ value: Any) -> String {
        let json = try! JSONSerialization.data(
            withJSONObject: value, options: .fragmentsAllowed)
        let text = String(data: json, encoding: .utf8)!
        let quoted = try! JSONSerialization.data(
            withJSONObject: text, options: .fragmentsAllowed)
        return String(data: quoted, encoding: .utf8)!
    }

    /// Delivers file URLs dropped onto the platform view into the page (issue
    /// #490). On macOS the Flutter platform-view container is the view in the
    /// responder chain, not the WKWebView, so WebKit's own file-drop path never
    /// runs and `event.dataTransfer.files` stays empty. The container reads the
    /// dropped URLs and calls this.
    ///
    /// A Finder drop produces `file://` URLs, and `fetch('file://…')` from a
    /// page is rejected by WebKit's CORS/scheme rules, so the bytes are read
    /// natively here (`NSData(contentsOf:)`) and handed to the page as base64.
    /// The page builds a real `File` from the decoded bytes and dispatches a
    /// `DataTransfer` on the element under the cursor, so the page's own
    /// `dragover`/`drop` handlers see `dataTransfer.files` populated. The file
    /// list crosses as a JSON array (`JSON.stringify` -> `JSON.parse`) rather
    /// than a string-interpolated literal, so quotes, backslashes and newlines
    /// in a path cannot break the generated script (a multi-file drop used to
    /// embed a real newline inside a JS string literal, a syntax error that
    /// silently dropped every file but the first).
    ///
    /// Issue #507: the dispatched events land on the element under the cursor
    /// in page CSS coordinates (the point is flipped and divided by
    /// `pageZoom`), each `File` carries a UTType-derived MIME type, and when the
    /// page ignores the synthetic drop (Gmail-class apps do) the same files are
    /// set on its file input with a `change` event.
    func deliverDroppedFileURLs(_ urls: [URL], at point: CGPoint) {
        guard !urls.isEmpty else { return }
        // #507: the container hands over an AppKit point; the page needs CSS
        // pixels, and `pageZoom`/`bounds` are main-thread state, so convert here.
        let pagePoint = cssPoint(fromAppKitPoint: point)
        // #507: reading every dropped file synchronously blocked the main
        // thread; the serial queue also keeps one drop in flight at a time, so
        // concurrent drops cannot pile their payloads up in memory (review).
        InAppWebView.fileDropQueue.async { [weak self] in
            var payloads: [[String: String]] = []
            var rejected: [String] = []
            var totalBytes = 0
            for url in urls {
                guard url.isFileURL else { continue }
                // Check the budget against the file size BEFORE reading, so a
                // huge file is never materialized just to be rejected.
                let size = (try? url.resourceValues(forKeys: [.fileSizeKey]))?.fileSize ?? 0
                guard totalBytes + size <= InAppWebView.maxFileDropBytes else {
                    rejected.append(url.lastPathComponent)
                    continue
                }
                guard let data = try? Data(contentsOf: url) else { continue }
                guard totalBytes + data.count <= InAppWebView.maxFileDropBytes else {
                    rejected.append(url.lastPathComponent)
                    continue
                }
                totalBytes += data.count
                payloads.append([
                    "name": url.lastPathComponent,
                    "type": InAppWebView.mimeType(for: url),
                    "base64": data.base64EncodedString(),
                ])
            }
            guard !payloads.isEmpty || !rejected.isEmpty else { return }
            let jsonLiteral = InAppWebView.jsonStringLiteral(payloads)
            let rejectedLiteral = InAppWebView.jsonStringLiteral(rejected)
            let x = pagePoint.x, y = pagePoint.y
            let script = """
            (async () => {
              try {
                const items = JSON.parse(\(jsonLiteral));
                const rejected = JSON.parse(\(rejectedLiteral));
                if (rejected.length) {
                  console.warn("deliverDroppedFileURLs skipped files over the drop size limit:", rejected);
                }
                const files = items.map((it) => {
                  const bin = atob(it.base64);
                  const bytes = new Uint8Array(bin.length);
                  for (let i = 0; i < bin.length; i++) { bytes[i] = bin.charCodeAt(i); }
                  return new File([bytes], it.name, { type: it.type });
                });
                if (!files.length) { return; }
                const dt = new DataTransfer();
                for (const f of files) { dt.items.add(f); }
                const el = document.elementFromPoint(\(x), \(y)) || document.body;
                const opts = { bubbles: true, cancelable: true, dataTransfer: dt };
                el.dispatchEvent(new DragEvent("dragenter", opts));
                el.dispatchEvent(new DragEvent("dragover", opts));
                el.dispatchEvent(new DragEvent("drop", opts));
                // Gmail-class apps ignore untrusted drag events; hand the same
                // files to the page's file input and fire the change it listens
                // for. Gated on the input still being empty, not on the drop's
                // return value: a page that only preventDefault()s (to suppress
                // navigation) consumed nothing, and an input the page already
                // filled must not be overwritten.
                let input = null;
                for (let n = el; n && !input; n = n.parentElement) {
                  if (n instanceof HTMLInputElement && n.type === "file") { input = n; break; }
                  input = n.querySelector ? n.querySelector('input[type="file"]') : null;
                }
                for (let n = document.activeElement; n && !input; n = n.parentElement) {
                  if (n instanceof HTMLInputElement && n.type === "file") { input = n; break; }
                  input = n.querySelector ? n.querySelector('input[type="file"]') : null;
                }
                if (!input) { input = document.querySelector('input[type="file"]'); }
                if (!input) { return; }
                if (input.files && input.files.length > 0) { return; }
                const inputDt = new DataTransfer();
                for (const f of files) { inputDt.items.add(f); }
                input.files = inputDt.files;
                input.dispatchEvent(new Event("change", { bubbles: true }));
              } catch (e) { console.warn("deliverDroppedFileURLs failed", e); }
            })();
            """
            DispatchQueue.main.async {
                guard let self = self else { return }
                self.evaluateJavaScript(script) { _, error in
                    if let error = error {
                        Logger(subsystem: "wtf.zikzak.inappwebview", category: "InAppWebView")
                            .error("deliverDroppedFileURLs evaluateJavaScript failed: \(error.localizedDescription, privacy: .public)")
                    }
                }
            }
        }
    }

    /// Converts an AppKit drop point (bottom-left origin, view points) into page
    /// CSS pixels (top-left origin, divided by `pageZoom`) for
    /// `document.elementFromPoint` (issue #507). The drop container is not
    /// flipped and is the same size as this web view, so only the y axis and the
    /// page zoom need correcting.
    func cssPoint(fromAppKitPoint point: CGPoint) -> CGPoint {
        let zoom = pageZoom > 0 ? pageZoom : 1
        return CGPoint(x: point.x / zoom, y: (bounds.height - point.y) / zoom)
    }

    /// The MIME type a page's `File` must carry for a dropped file, derived from
    /// the file's uniform type (`.png` -> `image/png`) instead of the bare path
    /// extension (`"png"` is not a MIME type, so `File.type` normalizes it to
    /// `""`) (issue #507).
    static func mimeType(for url: URL) -> String {
        if let type = UTType(filenameExtension: url.pathExtension),
            let mimeType = type.preferredMIMEType
        {
            return mimeType
        }
        return "application/octet-stream"
    }

    ///Binds the Flutter method channels for the platform view [viewId] to
    ///this webview. Used both by the main initializer and when a popup
    ///webview created by [createWebViewWith] is reparented into a new
    ///Flutter platform view.
    func bindChannels(registrar: FlutterPluginRegistrar, viewId: Any, channelName: String? = nil) {
        let finalChannelName = channelName ?? "dev.zuzu/zikzak_inappwebview_\(viewId)"
        channel = FlutterMethodChannel(name: finalChannelName, binaryMessenger: registrar.messenger)
        // Create the delegate BEFORE registering our own handler:
        // ChannelDelegate.init registers its own (empty) handle on the
        // channel, so InAppWebView.handle must be registered LAST to stay
        // effective — otherwise every Dart->Swift controller call would be
        // swallowed by the delegate's no-op handle and hang forever.
        channelDelegate = WebViewChannelDelegate(channel: channel)
        channel.setMethodCallHandler(self.handle)

        let findInteractionChannelName = "wtf.zikzak/zikzak_inappwebview_find_interaction_\(viewId)"
        findInteractionChannel = FlutterMethodChannel(
            name: findInteractionChannelName, binaryMessenger: registrar.messenger)
        findInteractionChannel.setMethodCallHandler(self.handleFindInteraction)

        // Replay any pending close event that occurred before the channel was bound
        if let windowId = windowId, InAppWebView.pendingCloseEvents.contains(windowId) {
            InAppWebView.pendingCloseEvents.remove(windowId)
            channel?.invokeMethod("onCloseWindow", arguments: nil)
        }
    }

    ///Fires the initial load from the creation [params] (headless webviews).
    ///
    ///Deliberately separated from `init` so callers can arm a readiness gate
    ///BEFORE the first navigation is issued. Handles `initialUrlRequest`,
    ///`initialFile` and `initialData` (mirrors the iOS port). No-op when the
    ///params carry no initial load.
    func makeInitialLoad(params: [String: Any]) {
        // #338: hold the initial load until any in-flight content-rule
        // compilation settles, so the first navigation cannot outrun the
        // rules (mirrors the iOS initial-load deferral).
        if isCompilingContentRuleLists {
            pendingContentRuleListLoad = { [weak self] in
                self?.makeInitialLoad(params: params)
            }
            return
        }
        let initialUrlRequest = params["initialUrlRequest"] as? [String: Any]
        let initialFile = params["initialFile"] as? String
        let initialData = params["initialData"] as? [String: Any]

        if let initialFile = initialFile {
            // Resolve through the registrar like the channel "loadFile"
            // handler does — initialFile may be a Flutter asset key, not an
            // absolute native path.
            guard let registrar = registrar,
                let fileURL = try? Util.getUrlAsset(
                    registrar: registrar, assetFilePath: initialFile)
            else {
                return
            }
            if fileURL.isFileURL {
                self.loadFileURL(
                    fileURL, allowingReadAccessTo: fileURL.deletingLastPathComponent())
            } else {
                self.load(URLRequest(url: fileURL))
            }
        } else if let initialData = initialData {
            self.loadInitialData(initialData)
        } else if let initialUrlRequest = initialUrlRequest {
            let request = URLRequest(fromPluginMap: initialUrlRequest)
            self.load(request)
        }
    }

    ///Issues the `initialData` load from the creation [params] (GUI and
    ///headless paths share this body, so the two cannot drift).
    ///
    ///Reads the `data` / `mimeType` / `encoding` / `baseUrl` keys of the
    ///`InAppWebViewInitialData` JSON. Routes a large `text/html` payload
    ///through `loadHTMLString` regardless of UTF-8 validity, because
    ///`load(_:mimeType:characterEncodingName:baseURL:)` (loadData) renders a
    ///blank page for large in-memory data (#480, zuraffa_browser#1215). Falls
    ///back to `loadHTMLString` when the payload is not valid UTF-8.
    private func loadInitialData(_ initialData: [String: Any]) {
        let data = initialData["data"] as? String ?? ""
        let mimeType = initialData["mimeType"] as? String ?? "text/html"
        let encoding = initialData["encoding"] as? String ?? "utf-8"
        let baseURL = URL(string: initialData["baseUrl"] as? String ?? "about:blank")
            ?? URL(string: "about:blank")!
        if mimeType == "text/html", data.utf8.count >= Self.largeInitialDataThreshold {
            self.loadHTMLString(data, baseURL: baseURL)
        } else if let dataData = data.data(using: .utf8) {
            self.load(
                dataData, mimeType: mimeType,
                characterEncodingName: encoding, baseURL: baseURL)
        } else {
            self.loadHTMLString(data, baseURL: baseURL)
        }
    }

    // MARK: - WebContent readiness gate (first-load race, issue #197)

    // TEMP DEBUG: print to stderr (captured by flutter test --verbose).
    private func debugLog(_ msg: String) {
        print("ZIKZAK_DEBUG: \(msg)")
    }

    /// Runs a navigation, queuing it until the WebContent process is fully up.
    ///
    /// A `load` issued while the WKWebView WebContent XPC process is still
    /// booting is silently dropped (no didStart / didFinish / didFail — the
    /// navigation simply never happens). `evaluateJavaScript` is queued by
    /// WebKit until the process and its default JS context exist, so the
    /// readiness gate's completion is the exact "process ready" signal. Until
    /// then we hold the latest load in `pendingFirstLoad`; only the most recent
    /// is kept because a newer navigation supersedes an earlier one.
    private func performLoad(_ load: @escaping () -> Void) {
        debugLog("PERFORM ready=\(isWebContentReady)")
        if isWebContentReady {
            load()
        } else {
            pendingFirstLoad = load
        }
    }

    /// Arms the WebContent readiness gate. Mirrors
    /// `HeadlessInAppWebViewManager.run()`'s process-readiness ping:
    /// `evaluateJavaScript("true")` is queued by WebKit until the WebContent
    /// process is fully up, so its completion handler is the exact "process
    /// ready" signal. Once ready we flush any load queued during `init` or
    /// from `onWebViewCreated` — no timeout constant required.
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

    ///Initializes a popup webview created by [createWebViewWith].
    ///
    ///The popup shares the source webview's [WKWebViewConfiguration]
    ///(including its userContentController, so the JS bridge and injected
    ///scripts are already in place) and has its method channels bound later,
    ///when the Flutter side creates a platform view for it.
    public override init(frame frameRect: NSRect, configuration: WKWebViewConfiguration) {
        super.init(frame: frameRect, configuration: configuration)
        // Bug #331 belt-and-braces (macOS parity, issue #337): this
        // designated initializer does not run the registrar init above, so
        // popup webviews created through init(frame:configuration:) need
        // their own root-clip pin. wantsLayer forces the backing layer to
        // exist now so the pin cannot be a silent no-op on a view that is
        // not yet in a layer-backed hierarchy.
        self.wantsLayer = true
        self.layer?.masksToBounds = true
        self.autoresizingMask = [.width, .height]
        self.navigationDelegate = self
        self.uiDelegate = self
    }


    public func printCurrentPage(
        settings: PrintJobSettings? = nil
    ) -> String? {
        var printJobId: String? = nil
        if let settings = settings, settings.handledByClient {
            printJobId = UUID().uuidString
        }

        let printInfo = NSPrintInfo()
        // NOTE: macOS NSPrintInfo has no jobName (iOS-only); the print job
        // label comes from PrintJobController.settings.jobName instead.
        if let settings = settings {
            if let orientationValue = settings.orientation,
               let orientation = NSPrintInfo.PaperOrientation.init(rawValue: orientationValue)
            {
                printInfo.orientation = orientation
            }
            if let margins = settings.margins {
                printInfo.topMargin = margins.top
                printInfo.bottomMargin = margins.bottom
                printInfo.leftMargin = margins.left
                printInfo.rightMargin = margins.right
            }
        }

        let printOperation = NSPrintOperation(view: self, printInfo: printInfo)
        printOperation.showsPrintPanel = settings?.animated ?? true
        printOperation.showsProgressPanel = true

        let animated = settings?.animated ?? true
        if let id = printJobId, let plugin = plugin {
            let printJob = PrintJobController(
                plugin: plugin, id: id, printOperation: printOperation, settings: settings, webView: self)
            plugin.printJobManager?.jobs[id] = printJob
            printJob.present(animated: animated)
        } else {
            printOperation.run()
        }

        return printJobId
    }
    deinit {
        if let windowId = windowId {
            InAppWebView.windowWebViews.removeValue(forKey: windowId)
        }
        popupWindow?.close()
        dispose()
    }

    public func dispose() {
        if !isDisposed {
            if windowId == nil {
                // Only the main webview owns the userContentController
                // registrations and KVO observers. Popup webviews share the
                // source webview's configuration, so tearing those down here
                // would break the opener.
                self.configuration.userContentController.removeScriptMessageHandler(
                    forName: "consoleHandler")
                self.configuration.userContentController.removeScriptMessageHandler(
                    forName: "onFindResultReceived")
                self.configuration.userContentController.removeScriptMessageHandler(
                    forName: "callHandler")
                self.configuration.userContentController.removeScriptMessageHandler(
                    forName: "onWebMessagePortMessageReceived")
                self.configuration.userContentController.removeScriptMessageHandler(
                    forName: "onWebMessageListenerPostMessageReceived")
                self.configuration.userContentController.removeScriptMessageHandler(
                    forName: "onScrollChangedReceived")
                self.removeObserver(self, forKeyPath: #keyPath(WKWebView.estimatedProgress))
                self.removeObserver(self, forKeyPath: #keyPath(WKWebView.url))
                self.removeObserver(self, forKeyPath: #keyPath(WKWebView.title))
                self.removeObserver(self, forKeyPath: #keyPath(WKWebView.pageZoom))
            }
            // Dispose any active WebMessage channels / listeners (#197).
            for (_, wmc) in webMessageChannels { wmc.dispose() }
            webMessageChannels.removeAll()
            for (_, wml) in webMessageListeners { wml.dispose() }
            webMessageListeners.removeAll()
            // Cancel any outstanding passkey ceremony so the webview is not
            // retained by a dangling ASAuthorizationController (#358).
            passkeyBridge?.cancelCeremony()
            passkeyBridge = nil
            channel?.setMethodCallHandler(nil)
            findInteractionChannel?.setMethodCallHandler(nil)
            isDisposed = true
        }
    }

    required init?(coder: NSCoder) {
        super.init(coder: coder)
    }

    public override func layout() {
        super.layout()
        guard let superview = superview else { return }
        let targetFrame = superview.bounds
        if frame != targetFrame {
            frame = targetFrame
        }
    }

    public override func observeValue(
        forKeyPath keyPath: String?, of object: Any?, change: [NSKeyValueChangeKey: Any]?,
        context: UnsafeMutableRawPointer?
    ) {
        guard !isDisposed else { return }

        if keyPath == #keyPath(WKWebView.estimatedProgress) {
            let progress = Int(self.estimatedProgress * 100)
            channel?.invokeMethod("onProgressChanged", arguments: ["progress": progress])
        } else if keyPath == #keyPath(WKWebView.url) {
            var arguments: [String: Any] = ["isReload": false]
            if let url = self.url?.absoluteString {
                arguments["url"] = url
            }
            channel?.invokeMethod("onUpdateVisitedHistory", arguments: arguments)
        } else if keyPath == #keyPath(WKWebView.title) {
            var arguments: [String: Any] = [:]
            if let title = self.title {
                arguments["title"] = title
            }
            channel?.invokeMethod("onTitleChanged", arguments: arguments)
        } else if keyPath == #keyPath(WKWebView.pageZoom) {
            // onZoomScaleChanged (#197). pageZoom is macOS 11+; floor is 12.
            let newScale = Float(self.pageZoom)
            let oldScale = Float(self.lastPageZoom)
            self.lastPageZoom = self.pageZoom
            channel?.invokeMethod(
                "onZoomScaleChanged", arguments: ["newScale": newScale, "oldScale": oldScale])
        } else {
            super.observeValue(forKeyPath: keyPath, of: object, change: change, context: context)
        }
    }

    public func handle(_ call: FlutterMethodCall, result: @escaping FlutterResult) {
        switch call.method {
        case "getUrl":
            result(self.url?.absoluteString)
        case "getTitle":
            result(self.title)
        case "getProgress":
            result(Int(self.estimatedProgress * 100))
        case "loadUrl":
            if let args = call.arguments as? [String: Any],
                let urlRequest = args["urlRequest"] as? [String: Any]
            {
                let request = URLRequest(fromPluginMap: urlRequest)
                self.performLoad { [weak self] in
                    self?.load(request)
                }
                result(true)
            } else {
                result(
                    FlutterError(code: "InAppWebView", message: "Invalid arguments", details: nil))
            }
        case "postUrl":
            if let args = call.arguments as? [String: Any],
               let urlStr = args["url"] as? String,
               let url = URL(string: urlStr),
               let postData = (args["postData"] as? FlutterStandardTypedData)?.data
            {
                var request = URLRequest(url: url)
                request.addValue(
                    "application/x-www-form-urlencoded", forHTTPHeaderField: "Content-Type")
                request.httpMethod = "POST"
                request.httpBody = postData
                self.performLoad { [weak self] in
                    self?.load(request)
                }
                result(true)
            } else {
                result(
                    FlutterError(code: "InAppWebView", message: "Invalid arguments", details: nil))
            }
        case "loadData":
            if let args = call.arguments as? [String: Any],
                let data = args["data"] as? String,
                let baseUrl = args["baseUrl"] as? String
            {
                let mimeType = args["mimeType"] as? String ?? "text/html"
                let encoding = args["encoding"] as? String ?? "utf-8"
                debugLog("LOAD_DATA handle")
                let baseURL = URL(string: baseUrl)
                let load = { [weak self] in
                    guard let self = self else { return }
                    if let dataData = data.data(using: .utf8) {
                        self.load(
                            dataData, mimeType: mimeType,
                            characterEncodingName: encoding,
                            baseURL: baseURL ?? URL(string: "about:blank")!)
                    } else {
                        self.loadHTMLString(data, baseURL: baseURL)
                    }
                }
                self.performLoad(load)
                result(true)
            } else {
                result(
                    FlutterError(code: "InAppWebView", message: "Invalid arguments", details: nil))
            }
        case "loadFile":
            if let args = call.arguments as? [String: Any],
               let assetFilePath = args["assetFilePath"] as? String
            {
                guard let registrar = self.registrar else {
                    result(
                        FlutterError(code: "InAppWebView", message: "Registrar not available", details: nil))
                    return
                }
                do {
                    let assetURL = try Util.getUrlAsset(
                        registrar: registrar, assetFilePath: assetFilePath)
                    self.performLoad { [weak self] in
                        guard let self = self else { return }
                        if assetURL.isFileURL {
                            self.loadFileURL(
                                assetURL,
                                allowingReadAccessTo: assetURL.deletingLastPathComponent())
                        } else {
                            self.load(URLRequest(url: assetURL))
                        }
                    }
                    result(true)
                } catch let error as NSError {
                    result(
                        FlutterError(
                            code: "InAppWebView", message: error.domain, details: nil))
                }
            } else {
                result(
                    FlutterError(code: "InAppWebView", message: "Invalid arguments", details: nil))
            }
        case "reload":
            self.reload()
            result(true)
        case "reloadFromOrigin":
            self.reloadFromOrigin()
            result(true)
        case "goBack":
            if self.canGoBack {
                self.goBack()
            }
            result(true)
        case "goForward":
            if self.canGoForward {
                self.goForward()
            }
            result(true)
        case "goBackOrForward":
            if let args = call.arguments as? [String: Any], let steps = args["steps"] as? Int {
                self.goBackOrForward(steps: steps)
            }
            result(true)
        case "canGoBack":
            result(self.canGoBack)
        case "canGoForward":
            result(self.canGoForward)
        case "canGoBackOrForward":
            if let args = call.arguments as? [String: Any], let steps = args["steps"] as? Int {
                result(self.canGoBackOrForward(steps: steps))
            } else {
                result(false)
            }
        case "isLoading":
            result(self.isLoading)
        case "stopLoading":
            self.stopLoading()
            result(true)
        case "getHtml":
            self.evaluateJavaScript("document.documentElement.outerHTML") { (value, error) in
                if let error = error {
                    result(
                        FlutterError(
                            code: "InAppWebView", message: error.localizedDescription, details: nil)
                    )
                } else {
                    result(value)
                }
            }
        case "getCopyBackForwardList":
            result(self.getCopyBackForwardList())
        case "getOriginalUrl":
            // WKWebView has no `currentOriginalUrl` like the iOS port caches;
            // backForwardList.currentItem?.initialURL is the closest analogue.
            result(self.backForwardList.currentItem?.initialURL.absoluteString)
        case "hasOnlySecureContent":
            result(self.hasOnlySecureContent)
        case "getCertificate":
            // macOS WKWebView does not expose the server trust object publicly,
            // so the certificate is only available via the auth-challenge flow
            // (tracked separately on the macOS auth-challenges branch). Return
            // nil rather than throwing MissingPluginException.
            result(nil)
        case "isSecureContext":
            self.evaluateJavaScript("window.isSecureContext") { (value, _) in
                result((value as? Bool) ?? false)
            }
        case "createPdf":
            if #available(macOS 11.0, *) {
                let pdfConfiguration = WKPDFConfiguration()
                if let args = call.arguments as? [String: Any],
                    let configMap = args["pdfConfiguration"] as? [String: Any]
                {
                    if let rectMap = configMap["rect"] as? [String: Double] {
                        let x = rectMap["x"] ?? 0
                        let y = rectMap["y"] ?? 0
                        let width = rectMap["width"] ?? 0
                        let height = rectMap["height"] ?? 0
                        pdfConfiguration.rect = CGRect(x: x, y: y, width: width, height: height)
                    }
                }

                // Issue #1218 (zuraffa_browser): on macOS 26.7+ WebKit renders
                // an uninitialized WKPDFConfiguration.rect as the visible
                // viewport bounds instead of the whole document, clipping
                // every context-menu / capture-box PDF export to the
                // on-screen region. An explicit non-zero, non-null rect
                // still wins (the block above); the unset, zero, or null
                // cases fall back to the full scrollable document bounds.
                //
                // Issue #481: `WKPDFConfiguration.rect` is declared
                // `NS_REFINED_FOR_SWIFT`, so the Swift overlay re-declares it
                // as `CGRect?`. `pdfConfiguration.rect.isNull` therefore does
                // not typecheck — `CGRect.isNull` is a member of the wrapped
                // `CGRect`, not of the optional. Reach it through the optional
                // (`?.isNull == true`) and cover the genuinely-unset case with
                // `== nil`.
                if pdfConfiguration.rect == nil || pdfConfiguration.rect == .zero || pdfConfiguration.rect?.isNull == true {
                    let docWidth = self.enclosingScrollView?.documentView?.bounds.width ?? self.bounds.width
                    let docHeight = self.enclosingScrollView?.documentView?.bounds.height ?? self.bounds.height
                    pdfConfiguration.rect = CGRect(x: 0, y: 0, width: docWidth, height: docHeight)
                }

                self.createPDF(configuration: pdfConfiguration) { res in
                    switch res {
                    case .success(let data):
                        result(data)
                    case .failure(let error):
                        // Issue #431 (zuraffa_browser#970): the native failure used to be discarded
                        // here (`case .failure(_): result(nil)`), so an
                        // app-context PDF export failed with zero diagnostic
                        // signal — no error text, no os_log line — and the
                        // Dart caller could not tell "unsupported platform"
                        // from a real render failure. Surface it: the
                        // unified log carries the full NSError, and Dart gets
                        // a typed FlutterError; nil stays the
                        // unsupported-platform path only (the #available else
                        // below).
                        let nsError = error as NSError
                        Logger(subsystem: "wtf.zikzak.inappwebview",
                               category: "InAppWebView")
                            .error("createPDF failed: \(nsError.description, privacy: .public)")
                        result(FlutterError(
                            code: createPdfFailedCode,
                            message: nsError.localizedDescription,
                            details: [
                                "domain": nsError.domain,
                                "code": nsError.code,
                            ]))
                    }
                }
            } else {
                result(nil)
            }
        case "createWebArchiveData":
            if #available(macOS 11.0, *) {
                self.createWebArchiveData(completionHandler: { res in
                    switch res {
                    case .success(let data):
                        result(data)
                    case .failure(_):
                        result(nil)
                    }
                })
            } else {
                result(nil)
            }
        case "saveWebArchive":
            if let args = call.arguments as? [String: Any],
               let filePath = args["filePath"] as? String,
               let autoname = args["autoname"] as? Bool,
               #available(macOS 11.0, *)
            {
                self.createWebArchiveData(completionHandler: { res in
                    switch res {
                    case .success(let data):
                        var localUrl = URL(fileURLWithPath: filePath)
                        if autoname {
                            if let url = self.url {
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
                                result(nil)
                                return
                            }
                        }
                        do {
                            try data.write(to: localUrl)
                            result(localUrl.path)
                        } catch {
                            result(nil)
                        }
                    case .failure(_):
                        result(nil)
                    }
                })
            } else {
                result(nil)
            }
        case "loadSimulatedRequest":
            if let args = call.arguments as? [String: Any],
               let urlRequestMap = args["urlRequest"] as? [String: Any],
               #available(macOS 11.0, *)
            {
                let request = URLRequest(fromPluginMap: urlRequestMap)
                if let dataTyped = args["data"] as? FlutterStandardTypedData {
                    let data = dataTyped.data
                    if let urlResponseMap = args["urlResponse"] as? [String: Any],
                       let urlString = urlResponseMap["url"] as? String,
                       let url = URL(string: urlString)
                    {
                        let mimeType = urlResponseMap["mimeType"] as? String ?? "text/html"
                        let encoding = urlResponseMap["encoding"] as? String ?? "utf-8"
                        let statusCode = urlResponseMap["statusCode"] as? Int ?? 200
                        let response = HTTPURLResponse(
                            url: url, statusCode: statusCode, httpVersion: nil,
                            headerFields: urlResponseMap["headers"] as? [String: String])!
                        self.loadSimulatedRequest(request, response: response, responseData: data)
                    } else {
                        let html = String(data: data, encoding: .utf8) ?? ""
                        self.loadSimulatedRequest(request, responseHTML: html)
                    }
                    result(true)
                } else {
                    result(false)
                }
            } else {
                result(false)
            }
        case "takeScreenshot":
            if #available(macOS 10.13, *) {
                var snapshotConfiguration: WKSnapshotConfiguration? = nil
                if let args = call.arguments as? [String: Any],
                    let configMap = args["screenshotConfiguration"] as? [String: Any?]
                {
                    snapshotConfiguration = WKSnapshotConfiguration()
                    if let rectMap = configMap["rect"] as? [String: Double] {
                        snapshotConfiguration!.rect = CGRect(
                            x: rectMap["x"] ?? 0,
                            y: rectMap["y"] ?? 0,
                            width: rectMap["width"] ?? 0,
                            height: rectMap["height"] ?? 0
                        )
                    }
                    if let snapshotWidth = configMap["snapshotWidth"] as? Double {
                        snapshotConfiguration!.snapshotWidth = NSNumber(value: snapshotWidth)
                    }
                    if let afterScreenUpdates = configMap["afterScreenUpdates"] as? Bool {
                        snapshotConfiguration!.afterScreenUpdates = afterScreenUpdates
                    }
                }

                // A headless WebView lives in an off-screen window that is
                // never shown, so it has no backing store and
                // `takeSnapshot` returns nil. Momentarily order the window to
                // the front (still at off-screen coordinates → invisible to
                // the user) so the window server composites it, and force a
                // post-update capture. We order it back out in the completion
                // handler once the snapshot is taken.
                if self.isHeadlessOffscreen {
                    self.window?.orderFront(nil)
                    if snapshotConfiguration == nil {
                        snapshotConfiguration = WKSnapshotConfiguration()
                    }
                    snapshotConfiguration?.afterScreenUpdates = true
                }

                self.takeSnapshot(with: snapshotConfiguration) { (image, error) -> Void in
                    if self.isHeadlessOffscreen {
                        self.window?.orderOut(nil)
                    }
                    var imageData: Data? = nil
                    if let screenshot = image {
                        if let configMap = (call.arguments as? [String: Any])?[
                            "screenshotConfiguration"] as? [String: Any?]
                        {
                            let compressFormat = configMap["compressFormat"] as? String ?? "PNG"
                            switch compressFormat {
                            case "JPEG":
                                let quality = Float((configMap["quality"] as? Int) ?? 100) / 100.0
                                if let tiffData = screenshot.tiffRepresentation,
                                    let bitmapRep = NSBitmapImageRep(data: tiffData)
                                {
                                    let properties: [NSBitmapImageRep.PropertyKey: Any] = [
                                        .compressionFactor: quality
                                    ]
                                    imageData = bitmapRep.representation(
                                        using: .jpeg, properties: properties)
                                }
                                break
                            case "PNG":
                                fallthrough
                            default:
                                if let tiffData = screenshot.tiffRepresentation,
                                    let bitmapRep = NSBitmapImageRep(data: tiffData)
                                {
                                    imageData = bitmapRep.representation(
                                        using: .png, properties: [:])
                                }
                            }
                        } else {
                            if let tiffData = screenshot.tiffRepresentation,
                                let bitmapRep = NSBitmapImageRep(data: tiffData)
                            {
                                imageData = bitmapRep.representation(using: .png, properties: [:])
                            }
                        }
                    }
                    result(imageData)
                }
            } else {
                result(nil)
            }
        case "evaluateJavascript":
            if let args = call.arguments as? [String: Any],
                let source = args["source"] as? String
            {
                let contentWorldMap = args["contentWorld"] as? [String: Any?]
                if let contentWorldMap = contentWorldMap,
                   let contentWorld = WKContentWorld.fromMap(map: contentWorldMap)
                {
                    // macOS 11+ WKContentWorld — floor is macOS 12, no gating needed.
                    self.evaluateJavaScript(source, in: nil, in: contentWorld) { outcome in
                        switch outcome {
                        case .success(let value):
                            result(value ?? NSNull())
                        case .failure(let error):
                            result(javaScriptExceptionError(error))
                        }
                    }
                } else {
                    self.evaluateJavaScript(source) { (value, error) in
                        if let error = error {
                            result(javaScriptExceptionError(error))
                        } else {
                            // WKWebView returns nil for undefined/void/Promise results.
                            // Return NSNull() so Dart receives null instead of crashing with
                            // "JavaScript execution returned a result of an unsupported type".
                            result(value ?? NSNull())
                        }
                    }
                }
            } else {
                result(
                    FlutterError(code: "InAppWebView", message: "Invalid arguments", details: nil))
            }
        case "pressKey":
            if let args = call.arguments as? [String: Any],
               let keyCode = args["keyCode"] as? Int {
                let characters = (args["characters"] as? String) ?? ""
                self.pressKey(keyCode: UInt16(keyCode), characters: characters)
                result(nil)
            } else {
                result(FlutterError(
                    code: "InAppWebView",
                    message: "pressKey: expected keyCode: Int",
                    details: nil))
            }
        case "callAsyncJavaScript":
            if let args = call.arguments as? [String: Any],
               let functionBody = args["functionBody"] as? String,
               #available(macOS 11.0, *)
            {
                let functionArguments = args["arguments"] as? [String: Any] ?? [:]
                var contentWorld = WKContentWorld.page
                if let contentWorldMap = args["contentWorld"] as? [String: Any?] {
                    contentWorld = WKContentWorld.fromMap(map: contentWorldMap) ?? .page
                }
                self.callAsyncJavaScript(
                    functionBody, arguments: functionArguments, in: nil, in: contentWorld
                ) { (evalResult) in
                    var body: [String: Any?] = [
                        "value": nil,
                        "error": nil,
                    ]
                    switch evalResult {
                    case .success(let value):
                        body["value"] = value
                    case .failure(let error):
                        body["error"] = javaScriptExceptionMessage(error)
                    }
                    result(body)
                }
            } else {
                result(nil)
            }
        case "injectJavascriptFileFromUrl":
            if let args = call.arguments as? [String: Any],
               let urlFile = args["urlFile"] as? String
            {
                self.injectJavascriptFileFromUrl(
                    urlFile: urlFile,
                    scriptHtmlTagAttributes: args["scriptHtmlTagAttributes"] as? [String: Any?])
                result(true)
            } else {
                result(
                    FlutterError(code: "InAppWebView", message: "Invalid arguments", details: nil))
            }
        case "injectCSSCode":
            if let args = call.arguments as? [String: Any], let source = args["source"] as? String {
                self.injectCSSCode(source: source)
                result(true)
            } else {
                result(
                    FlutterError(code: "InAppWebView", message: "Invalid arguments", details: nil))
            }
        case "injectCSSFileFromUrl":
            if let args = call.arguments as? [String: Any],
               let urlFile = args["urlFile"] as? String
            {
                self.injectCSSFileFromUrl(
                    urlFile: urlFile,
                    cssLinkHtmlTagAttributes: args["cssLinkHtmlTagAttributes"] as? [String: Any?])
                result(true)
            } else {
                result(
                    FlutterError(code: "InAppWebView", message: "Invalid arguments", details: nil))
            }
        case "addUserScript":
            if let args = call.arguments as? [String: Any],
               let userScriptMap = args["userScript"] as? [String: Any?],
               let userScript = UserScript.fromMap(map: userScriptMap)
            {
                self.configuration.userContentController.addUserScript(userScript)
                self.userOnlyScripts.append(userScript)
            }
            result(true)
        case "removeUserScript":
            if let args = call.arguments as? [String: Any],
               let index = args["index"] as? Int,
               let userScriptMap = args["userScript"] as? [String: Any?],
               let userScript = UserScript.fromMap(map: userScriptMap)
            {
                self.removeUserOnlyScript(at: index, matching: userScript)
            }
            result(true)
        case "removeUserScriptsByGroupName":
            if let args = call.arguments as? [String: Any],
               let groupName = args["groupName"] as? String
            {
                self.removeUserOnlyScriptsByGroupName(groupName: groupName)
            }
            result(true)
        case "removeAllUserScripts":
            self.removeAllUserOnlyScripts()
            result(true)
        case "setSettings":
            if let args = call.arguments as? [String: Any],
                let settingsMap =
                    (args["initialSettings"] as? [String: Any?])
                    ?? (args["settings"] as? [String: Any?])
            {
                let newSettings = InAppWebViewSettings()
                let _ = newSettings.parse(settings: settingsMap)
                self.setSettings(
                    newSettings: newSettings, newSettingsMap: settingsMap as! [String: Any])
                result(true)
            } else {
                result(
                    FlutterError(code: "InAppWebView", message: "Invalid arguments", details: nil))
            }
        case "getSettings":
            if let settings = self.settings {
                result(settings.getRealSettings(obj: self))
            } else {
                result([String: Any?]())
            }
        case "scrollTo":
            if let args = call.arguments as? [String: Any],
               let x = args["x"] as? Int, let y = args["y"] as? Int
            {
                let animated = args["animated"] as? Bool ?? false
                self.scrollTo(x: x, y: y, animated: animated)
            }
            result(true)
        case "scrollBy":
            if let args = call.arguments as? [String: Any],
               let x = args["x"] as? Int, let y = args["y"] as? Int
            {
                let animated = args["animated"] as? Bool ?? false
                self.scrollBy(x: x, y: y, animated: animated)
            }
            result(true)
        case "getScrollX":
            result(Int(self.enclosingScrollView?.contentView.bounds.origin.x ?? 0))
        case "getScrollY":
            result(Int(self.enclosingScrollView?.contentView.bounds.origin.y ?? 0))
        case "getContentHeight":
            result(Int64(self.enclosingScrollView?.documentView?.bounds.height ?? 0))
        case "getContentWidth":
            result(Int64(self.enclosingScrollView?.documentView?.bounds.width ?? 0))
        case "zoomBy":
            if let args = call.arguments as? [String: Any],
               let zoomFactor = (args["zoomFactor"] as? NSNumber)?.floatValue
            {
                // macOS WKWebView uses `pageZoom` (macOS 11+) rather than
                // UIScrollView.zoomScale. `animated` is ignored — pageZoom is
                // not animatable.
                if #available(macOS 11.0, *) {
                    self.pageZoom = self.pageZoom * CGFloat(zoomFactor)
                }
            }
            result(true)
        case "getZoomScale":
            if #available(macOS 11.0, *) {
                result(Float(self.pageZoom))
            } else {
                result(Float(1.0))
            }
        case "canScrollVertically":
            let contentHeight = Int64(self.enclosingScrollView?.documentView?.bounds.height ?? 0)
            result(contentHeight > Int64(self.bounds.height))
        case "canScrollHorizontally":
            let contentWidth = Int64(self.enclosingScrollView?.documentView?.bounds.width ?? 0)
            result(contentWidth > Int64(self.bounds.width))
        case "pauseTimers":
            self.pauseTimers()
            result(true)
        case "resumeTimers":
            self.resumeTimers()
            result(true)
        case "getSelectedText":
            if self.configuration.defaultWebpagePreferences.allowsContentJavaScript {
                self.evaluateJavaScript(PluginScriptsUtil.GET_SELECTED_TEXT_JS_SOURCE) { (value, _) in
                    result(value ?? "")
                }
            } else {
                result("")
            }
        case "getHitTestResult":
            self.getHitTestResult { (hitTestResult) in
                result(hitTestResult.toMap())
            }
        case "clearFocus":
            self.window?.makeFirstResponder(nil)
            result(true)
        case "setContextMenu":
            if let args = call.arguments as? [String: Any] {
                self.contextMenu = args["contextMenu"] as? [String: Any]
            }
            result(true)
        case "requestFocusNodeHref":
            // No equivalent of the iOS `_lastAnchorOrImageTouched` plugin
            // script on macOS; query the focused anchor directly.
            self.evaluateJavaScript("""
                (function() {
                    var el = document.activeElement;
                    if (el && el.tagName && el.tagName.toLowerCase() === 'a') {
                        return {"href": el.href, "text": el.text, "url": el.href};
                    }
                    return null;
                })();
                """) { (value, _) in
                result(value)
            }
        case "requestImageRef":
            // Query the last right-clicked image if available.
            if let point = self.lastRightClickPoint {
                let x = Int(point.x)
                let y = Int(point.y)
                self.evaluateJavaScript(self.hitTestJS(x: x, y: y)) { (value, _) in
                    result(value)
                }
            } else {
                result(nil)
            }
        case "getMetaThemeColor":
            if #available(macOS 11.0, *) {
                // WKWebView.themeColor is macOS 11+; hexString helper is not
                // ported, so format manually.
                if let color = self.themeColor {
                    result(self.nsColorToHexString(color))
                } else {
                    result(nil)
                }
            } else {
                result(nil)
            }
        case "isInFullscreen":
            // macOS WKWebView has no `fullscreenState` / `inFullscreen`
            // property. Element-fullscreen is handled by the app via
            // custom JS; return false as a documented exception.
            // onEnterFullscreen / onExitFullscreen share the exception
            // (issue #502): the Dart docs name
            // NSWindow.didEnterFullScreenNotification, but nothing in this
            // package observes it or emits either callback, so attaching
            // them can never run anything.
            result(false)
        case "pauseAllMediaPlayback":
            if #available(macOS 11.0, *) {
                self.pauseAllMediaPlayback(completionHandler: {
                    result(true)
                })
            } else {
                result(false)
            }
        case "setAllMediaPlaybackSuspended":
            if let args = call.arguments as? [String: Any],
               let suspended = args["suspended"] as? Bool,
               #available(macOS 11.0, *)
            {
                self.setAllMediaPlaybackSuspended(suspended, completionHandler: {
                    result(true)
                })
            } else {
                result(false)
            }
        case "closeAllMediaPresentations":
            if #available(macOS 11.0, *) {
                self.closeAllMediaPresentations(completionHandler: {
                    result(true)
                })
            } else {
                result(false)
            }
        case "requestMediaPlaybackState":
            if #available(macOS 11.0, *) {
                self.requestMediaPlaybackState(completionHandler: { (state) in
                    result(state.rawValue)
                })
            } else {
                result(nil)
            }
        case "getCameraCaptureState":
            if #available(macOS 11.0, *) {
                result(self.cameraCaptureState.rawValue)
            } else {
                result(nil)
            }
        case "setCameraCaptureState":
            if let args = call.arguments as? [String: Any],
               let stateInt = args["state"] as? Int,
               let state = WKMediaCaptureState.init(rawValue: stateInt),
               #available(macOS 11.0, *)
            {
                self.setCameraCaptureState(state) {
                    result(true)
                }
            } else {
                result(false)
            }
        case "getMicrophoneCaptureState":
            if #available(macOS 11.0, *) {
                result(self.microphoneCaptureState.rawValue)
            } else {
                result(nil)
            }
        case "setMicrophoneCaptureState":
            if let args = call.arguments as? [String: Any],
               let stateInt = args["state"] as? Int,
               let state = WKMediaCaptureState.init(rawValue: stateInt),
               #available(macOS 11.0, *)
            {
                self.setMicrophoneCaptureState(state) {
                    result(true)
                }
            } else {
                result(false)
            }
        case "createWebMessageChannel":
            if let plugin = self.plugin {
                let id = UUID().uuidString
                let webMessageChannel = WebMessageChannel(plugin: plugin, id: id)
                webMessageChannels[id] = webMessageChannel
                webMessageChannel.initJsInstance(webView: self) { (_) in
                    result(webMessageChannel.toMap())
                }
            } else {
                result(nil)
            }
        case "postWebMessage":
            if let args = call.arguments as? [String: Any],
               let messageMap = args["message"] as? [String: Any?]
            {
                let targetOrigin = args["targetOrigin"] as? String ?? "*"
                let message = WebMessage.fromMap(map: messageMap)
                // Resolve any port references to active WebMessageChannels.
                var ports: [WebMessagePort] = []
                if let notConnectedPorts = message.ports {
                    for notConnectedPort in notConnectedPorts {
                        if let webMessageChannel = webMessageChannels[notConnectedPort.webMessageChannelId] {
                            ports.append(webMessageChannel.ports[Int(notConnectedPort.index)])
                        }
                    }
                }
                message.ports = ports
                do {
                    try self.postWebMessage(message: message, targetOrigin: targetOrigin) {
                        (_) in
                        result(true)
                    }
                } catch let error as NSError {
                    result(
                        FlutterError(
                            code: "InAppWebView", message: error.domain, details: nil))
                }
            } else {
                result(false)
            }
        case "addWebMessageListener":
            if let args = call.arguments as? [String: Any],
               let listenerMap = args["webMessageListener"] as? [String: Any?],
               let plugin = self.plugin,
               let webMessageListener = WebMessageListener.fromMap(plugin: plugin, map: listenerMap)
            {
                webMessageListeners[webMessageListener.id] = webMessageListener
                webMessageListener.initJsInstance(webView: self)
                result(true)
            } else {
                result(false)
            }
        case "printCurrentPage":
            if let args = call.arguments as? [String: Any],
               let settingsMap = args["settings"] as? [String: Any?] {
                let settings = PrintJobSettings()
                let _ = settings.parse(settings: settingsMap)
                result(self.printCurrentPage(settings: settings))
            } else {
                result(self.printCurrentPage())
            }
            break
        default:
            result(FlutterMethodNotImplemented)
        }
    }

    // MARK: - Issue #197 helper methods

    func goBackOrForward(steps: Int) {
        if canGoBackOrForward(steps: steps) {
            if steps > 0 {
                let index = steps - 1
                if index < self.backForwardList.forwardList.count {
                    go(to: self.backForwardList.forwardList[index])
                }
            } else if steps < 0 {
                let backListLength = self.backForwardList.backList.count
                let index = backListLength + steps
                if index >= 0 && index < backListLength {
                    go(to: self.backForwardList.backList[index])
                }
            }
        }
    }

    func canGoBackOrForward(steps: Int) -> Bool {
        let currentIndex = self.backForwardList.backList.count
        return (steps >= 0)
            ? steps <= self.backForwardList.forwardList.count
            : currentIndex + steps >= 0
    }

    func getCopyBackForwardList() -> [String: Any] {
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
            historyItemMap["title"] = historyItem.title ?? ""
            historyItemMap["url"] = historyItem.url.absoluteString
            history.append(historyItemMap)
        }

        var result: [String: Any] = [:]
        result["list"] = history
        result["currentIndex"] = currentIndex
        return result
    }

    func scrollTo(x: Int, y: Int, animated: Bool) {
        guard let clipView = enclosingScrollView?.contentView else {
            self.evaluateJavaScript("window.scrollTo(\(x), \(y));", completionHandler: nil)
            return
        }
        let point = NSPoint(x: x, y: y)
        if animated {
            NSAnimationContext.runAnimationGroup({ context in
                context.allowsImplicitAnimation = true
                context.duration = 0.25
                clipView.scroll(to: point)
                enclosingScrollView?.reflectScrolledClipView(clipView)
            }, completionHandler: nil)
        } else {
            clipView.scroll(to: point)
            enclosingScrollView?.reflectScrolledClipView(clipView)
        }
    }

    func scrollBy(x: Int, y: Int, animated: Bool) {
        let origin = enclosingScrollView?.contentView.bounds.origin ?? .zero
        scrollTo(x: Int(origin.x) + x, y: Int(origin.y) + y, animated: animated)
    }

    func pauseTimers() {
        if !isPausedTimers {
            isPausedTimers = true
            // Same alert()-based hack the iOS port uses — WebKit has no public
            // "pause JS timers" API. The alert dialog blocks the JS thread,
            // which effectively pauses timers. resumeTimers dismisses it.
            let script = "alert();"
            self.evaluateJavaScript(script, completionHandler: nil)
        }
    }

    func resumeTimers() {
        if isPausedTimers {
            if let completionHandler = isPausedTimersCompletionHandler {
                self.isPausedTimersCompletionHandler = nil
                completionHandler()
            }
            isPausedTimers = false
        }
    }

    func injectJavascriptFileFromUrl(urlFile: String, scriptHtmlTagAttributes: [String: Any?]?) {
        var scriptAttributes = ""
        if let attrs = scriptHtmlTagAttributes {
            if let typeAttr = attrs["type"] as? String {
                scriptAttributes +=
                    " script.type = '\(typeAttr.replacingOccurrences(of: "\'", with: "\\'"))'; "
            }
            if let idAttr = attrs["id"] as? String {
                let id = idAttr.replacingOccurrences(of: "\'", with: "\\'")
                scriptAttributes += " script.id = '\(id)'; "
                scriptAttributes += """
                    script.onload = function() {
                        if (window.\(JAVASCRIPT_BRIDGE_NAME) != null) {
                            window.\(JAVASCRIPT_BRIDGE_NAME).callHandler('onInjectedScriptLoaded', '\(id)');
                        }
                    };
                    script.onerror = function() {
                        if (window.\(JAVASCRIPT_BRIDGE_NAME) != null) {
                            window.\(JAVASCRIPT_BRIDGE_NAME).callHandler('onInjectedScriptError', '\(id)');
                        }
                    };
                    """
            }
            if let asyncAttr = attrs["async"] as? Bool, asyncAttr {
                scriptAttributes += " script.async = true; "
            }
            if let deferAttr = attrs["defer"] as? Bool, deferAttr {
                scriptAttributes += " script.defer = true; "
            }
            if let crossOriginAttr = attrs["crossOrigin"] as? String {
                scriptAttributes +=
                    " script.crossOrigin = '\(crossOriginAttr.replacingOccurrences(of: "\'", with: "\\'"))'; "
            }
            if let integrityAttr = attrs["integrity"] as? String {
                scriptAttributes +=
                    " script.integrity = '\(integrityAttr.replacingOccurrences(of: "\'", with: "\\'"))'; "
            }
            if let noModuleAttr = attrs["noModule"] as? Bool, noModuleAttr {
                scriptAttributes += " script.noModule = true; "
            }
            if let nonceAttr = attrs["nonce"] as? String {
                scriptAttributes +=
                    " script.nonce = '\(nonceAttr.replacingOccurrences(of: "\'", with: "\\'"))'; "
            }
            if let referrerPolicyAttr = attrs["referrerPolicy"] as? String {
                scriptAttributes +=
                    " script.referrerPolicy = '\(referrerPolicyAttr.replacingOccurrences(of: "\'", with: "\\'"))'; "
            }
        }
        // %@ is replaced by the JSON-escaped urlFile via injectDeferredObject.
        let jsWrapper =
            "(function(d) { var script = d.createElement('script'); \(scriptAttributes) script.src = %@; d.body.appendChild(script); })(document);"
        injectDeferredObject(source: urlFile, withWrapper: jsWrapper)
    }

    func injectCSSCode(source: String) {
        let jsWrapper =
            "(function(d) { var style = d.createElement('style'); style.innerHTML = %@; d.head.appendChild(style); })(document);"
        injectDeferredObject(source: source, withWrapper: jsWrapper)
    }

    func injectCSSFileFromUrl(urlFile: String, cssLinkHtmlTagAttributes: [String: Any?]?) {
        var cssLinkAttributes = ""
        var alternateStylesheet = ""
        if let attrs = cssLinkHtmlTagAttributes {
            if let idAttr = attrs["id"] as? String {
                cssLinkAttributes +=
                    " link.id = '\(idAttr.replacingOccurrences(of: "\'", with: "\\'"))'; "
            }
            if let mediaAttr = attrs["media"] as? String {
                cssLinkAttributes +=
                    " link.media = '\(mediaAttr.replacingOccurrences(of: "\'", with: "\\'"))'; "
            }
            if let crossOriginAttr = attrs["crossOrigin"] as? String {
                cssLinkAttributes +=
                    " link.crossOrigin = '\(crossOriginAttr.replacingOccurrences(of: "\'", with: "\\'"))'; "
            }
            if let integrityAttr = attrs["integrity"] as? String {
                cssLinkAttributes +=
                    " link.integrity = '\(integrityAttr.replacingOccurrences(of: "\'", with: "\\'"))'; "
            }
            if let referrerPolicyAttr = attrs["referrerPolicy"] as? String {
                cssLinkAttributes +=
                    " link.referrerPolicy = '\(referrerPolicyAttr.replacingOccurrences(of: "\'", with: "\\'"))'; "
            }
            if let disabledAttr = attrs["disabled"] as? Bool, disabledAttr {
                cssLinkAttributes += " link.disabled = true; "
            }
            if let alternateAttr = attrs["alternate"] as? Bool, alternateAttr {
                alternateStylesheet = "alternate "
            }
            if let titleAttr = attrs["title"] as? String {
                cssLinkAttributes +=
                    " link.title = '\(titleAttr.replacingOccurrences(of: "\'", with: "\\'"))'; "
            }
        }
        let jsWrapper =
            "(function(d) { var link = d.createElement('link'); link.rel='\(alternateStylesheet)stylesheet', link.type='text/css'; \(cssLinkAttributes) link.href = %@; d.head.appendChild(link); })(document);"
        injectDeferredObject(source: urlFile, withWrapper: jsWrapper)
    }

    /// Common helper for the `inject*` family. `withWrapper` must contain a
    /// single `%@` placeholder which is replaced by the JSON-encoded `source`.
    private func injectDeferredObject(source: String, withWrapper: String?) {
        let jsonData = Util.JSONStringify(value: source)
        if let withWrapper = withWrapper {
            let script = withWrapper.replacingOccurrences(of: "%@", with: jsonData)
            self.evaluateJavaScript(script, completionHandler: nil)
        } else {
            self.evaluateJavaScript(source, completionHandler: nil)
        }
    }

    func getHitTestResult(completionHandler: @escaping (HitTestResult) -> Void) {
        guard let point = lastRightClickPoint else {
            completionHandler(HitTestResult(type: .unknownType, extra: nil))
            return
        }
        let x = Int(point.x)
        let y = Int(point.y)
        self.evaluateJavaScript(hitTestJS(x: x, y: y)) { (value, _) in
            if let map = value as? [String: Any?],
               let hitTestResult = HitTestResult.fromMap(map: map)
            {
                completionHandler(hitTestResult)
            } else {
                completionHandler(HitTestResult(type: .unknownType, extra: nil))
            }
        }
    }

    /// JS hit-test helper used by both `getHitTestResult` and
    /// `onLongPressHitTestResult` (right-click on macOS).
    private func hitTestJS(x: Int, y: Int) -> String {
        return """
        (function(x, y) {
            var el = document.elementFromPoint(x, y);
            if (!el) return {"type": 0, "extra": null};
            var type = 0; var extra = null;
            var tag = el.tagName ? el.tagName.toLowerCase() : "";
            if (tag === 'a') { type = 7; extra = el.href; }
            else if (tag === 'img') { type = 5; extra = el.src; }
            else if (tag === 'input' || tag === 'textarea') { type = 9; }
            else {
                var anchor = el.closest('a');
                if (anchor) { type = 8; extra = anchor.href; }
                else {
                    var img = el.closest('img');
                    if (img) { type = 5; extra = img.src; }
                }
            }
            return {"type": type, "extra": extra};
        })(\(x), \(y));
        """
    }

    /// Inject one of the plugin's own scripts and remember it, so a later
    /// `rebuildUserOnlyScripts()` can put it back.
    private func addPluginUserScript(_ userScript: WKUserScript) {
        pluginUserScripts.append(userScript)
        configuration.userContentController.addUserScript(userScript)
    }

    /// Issue #478: returns the per-origin NotificationBridge, creating it on
    /// first use. The bridge is the `UNUserNotificationCenterDelegate` and
    /// routes taps back to Dart via `onNotificationTap`.
    private func notificationBridge(forOrigin origin: String) -> NotificationBridge {
        if let bridge = notificationBridges[origin] {
            return bridge
        }
        let bridge = NotificationBridge(webView: self, origin: origin)
        notificationBridges[origin] = bridge
        return bridge
    }

    /// Remove a single user script at `index` matching `script`. WKUserContentController
    /// has no single-script removal, so we rebuild the whole list.
    private func removeUserOnlyScript(at index: Int, matching script: UserScript) {
        guard index >= 0 && index < userOnlyScripts.count else { return }
        // Only remove if the entry at `index` matches the supplied script
        // (same source + injectionTime), mirroring iOS behaviour.
        let entry = userOnlyScripts[index]
        if entry.source == script.source && entry.injectionTime == script.injectionTime {
            userOnlyScripts.remove(at: index)
            rebuildUserOnlyScripts()
        }
    }

    private func removeUserOnlyScriptsByGroupName(groupName: String) {
        userOnlyScripts.removeAll(where: { $0.groupName == groupName })
        rebuildUserOnlyScripts()
    }

    private func removeAllUserOnlyScripts() {
        userOnlyScripts.removeAll()
        rebuildUserOnlyScripts()
    }

    /// Rebuild the WKUserContentController's user script list from the tracked
    /// `pluginUserScripts` + `userOnlyScripts` arrays. Called after any removal.
    ///
    /// Both halves are required: the plugin's own scripts (bridge, passkeys,
    /// print, find-interaction, web messages) and the ones Dart added. The
    /// rebuild used to re-add only the JS bridge, so a group removal silently
    /// dropped every other always-on script.
    private func rebuildUserOnlyScripts() {
        let ucc = configuration.userContentController
        ucc.removeAllUserScripts()
        for s in pluginUserScripts {
            ucc.addUserScript(s)
        }
        for s in userOnlyScripts {
            ucc.addUserScript(s)
        }
    }

    /// Post a WebMessage to the page, optionally transferring ports.
    func postWebMessage(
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
                    "\(WEB_MESSAGE_CHANNELS_VARIABLE_NAME)['\(port.webMessageChannelId)'].\(port.name)"
                )
            }
            portsString = "[" + portArrayString.joined(separator: ", ") + "]"
        }

        let url = URL(string: targetOrigin)?.absoluteString ?? "*"
        let source = """
            (function() {
                var targetOrigin = "\(url)";
                try {
                    window.postMessage(\(message.jsData), targetOrigin, \(portsString));
                } catch (e) {
                    // Some pages override window.postMessage; fall back to
                    // dispatching a MessageEvent directly.
                    var event = new MessageEvent('message', {
                        data: \(message.jsData),
                        origin: targetOrigin,
                        ports: \(portsString) === "null" ? [] : \(portsString)
                    });
                    window.dispatchEvent(event);
                }
            })();
            """
        self.evaluateJavaScript(source) { (_, _) in
            completionHandler?(nil)
        }
        message.dispose()
    }

    /// Convert an NSColor to a #RRGGBBAA / #RRGGBB hex string for
    /// `getMetaThemeColor` (the iOS port uses a UIColor.hexString extension).
    private func nsColorToHexString(_ color: NSColor) -> String? {
        guard let rgb = color.usingColorSpace(.sRGB) else { return nil }
        let r = Int(round(rgb.redComponent * 255))
        let g = Int(round(rgb.greenComponent * 255))
        let b = Int(round(rgb.blueComponent * 255))
        let a = rgb.alphaComponent
        if a >= 0.999 {
            return String(format: "#%02X%02X%02X", r, g, b)
        }
        let ai = Int(round(a * 255))
        return String(format: "#%02X%02X%02X%02X", r, g, b, ai)
    }

    func setSettings(newSettings: InAppWebViewSettings, newSettingsMap: [String: Any]) {
        // webAuthenticationSupport is creation-time only: the underlying
        // WKWebViewConfiguration is immutable after the WKWebView is created,
        // so a runtime change is a no-op. Surface it instead of silently
        // dropping it (issue #272).
        if newSettingsMap["webAuthenticationSupport"] != nil
            && settings != nil && settings!.webAuthenticationSupport != newSettings.webAuthenticationSupport
        {
            // Issue #384 B1: same stance as the creation-time warning —
            // in-page ceremonies ride the unconditional #358 bridge, so a
            // runtime change can neither re-arm nor disarm the shim.
            print(
                "webAuthenticationSupport cannot be changed after the WebView has been created (WKWebViewConfiguration is immutable); ignoring the new value. In-page ceremonies ride the unconditional #358 bridge regardless; this setting is diagnostic-only on macOS."
            )
        }

        // isElementFullscreenEnabled is creation-time only (issue #502): the
        // underlying WKWebViewConfiguration is immutable after the WKWebView
        // is created, so a runtime change is a no-op. Surface it instead of
        // silently dropping it (the webAuthenticationSupport precedent).
        // Compare against the APPLIED preference, never the last requested
        // settings value: `settings` is nil until the first call and equals
        // the last request afterwards, so it would miss both a runtime change
        // after a null initial map and a repeated change after one warning.
        // During creation the applied value already equals the request, so
        // this does not fire there.
        if #available(macOS 12.3, *),
           newSettingsMap["isElementFullscreenEnabled"] != nil,
           configuration.preferences.isElementFullscreenEnabled
               != newSettings.isElementFullscreenEnabled
        {
            print(
                "isElementFullscreenEnabled cannot be changed after the WebView has been created (WKWebViewConfiguration is immutable); ignoring the new value."
            )
        }

        if newSettingsMap["userAgent"] != nil
            && settings?.userAgent != newSettings.userAgent
            && newSettings.userAgent != ""
        {
            customUserAgent = newSettings.userAgent
        }

        if newSettingsMap["applicationNameForUserAgent"] != nil
            && settings?.applicationNameForUserAgent != newSettings.applicationNameForUserAgent
            && newSettings.applicationNameForUserAgent != ""
        {
            configuration.applicationNameForUserAgent = newSettings.applicationNameForUserAgent
        }

        if newSettingsMap["javaScriptEnabled"] != nil
            && settings?.javaScriptEnabled != newSettings.javaScriptEnabled
        {
            configuration.defaultWebpagePreferences.allowsContentJavaScript = newSettings.javaScriptEnabled
        }

        if newSettingsMap["javaScriptCanOpenWindowsAutomatically"] != nil
            && settings?.javaScriptCanOpenWindowsAutomatically
                != newSettings.javaScriptCanOpenWindowsAutomatically
        {
            configuration.preferences.javaScriptCanOpenWindowsAutomatically =
                newSettings.javaScriptCanOpenWindowsAutomatically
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

        if newSettingsMap["allowsLinkPreview"] != nil
            && settings?.allowsLinkPreview != newSettings.allowsLinkPreview
        {
            allowsLinkPreview = newSettings.allowsLinkPreview
        }

        if newSettingsMap["allowsAirPlayForMediaPlayback"] != nil
            && settings?.allowsAirPlayForMediaPlayback != newSettings.allowsAirPlayForMediaPlayback
        {
            configuration.allowsAirPlayForMediaPlayback = newSettings.allowsAirPlayForMediaPlayback
        }

        if newSettingsMap["minimumFontSize"] != nil
            && settings?.minimumFontSize != newSettings.minimumFontSize
        {
            configuration.preferences.minimumFontSize = CGFloat(newSettings.minimumFontSize)
        }

        if #available(macOS 10.12, *) {
            if newSettingsMap["mediaPlaybackRequiresUserGesture"] != nil
                && settings?.mediaPlaybackRequiresUserGesture
                    != newSettings.mediaPlaybackRequiresUserGesture
            {
                configuration.mediaTypesRequiringUserActionForPlayback =
                    newSettings.mediaPlaybackRequiresUserGesture ? .all : []
            }
        }

        // allowsInlineMediaPlayback is not available on macOS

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

        if newSettingsMap["transparentBackground"] != nil
            && settings?.transparentBackground != newSettings.transparentBackground
        {
            if newSettings.transparentBackground {
                self.setValue(false, forKey: "drawsBackground")
                self.layer?.backgroundColor = NSColor.clear.cgColor
            } else {
                self.setValue(true, forKey: "drawsBackground")
                self.layer?.backgroundColor = nil
            }
        }

        if newSettingsMap["incognito"] != nil && settings?.incognito != newSettings.incognito
            && newSettings.incognito
        {
            configuration.websiteDataStore = WKWebsiteDataStore.nonPersistent()
        } else if newSettingsMap["cacheEnabled"] != nil
            && settings?.cacheEnabled != newSettings.cacheEnabled && newSettings.cacheEnabled
        {
            configuration.websiteDataStore = WKWebsiteDataStore.default()
        }

        if #available(macOS 11.0, *) {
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
            if newSettingsMap["mediaType"] != nil && settings?.mediaType != newSettings.mediaType {
                mediaType = newSettings.mediaType
            }
        }

        if #available(macOS 13.3, *) {
            if newSettingsMap["isTextInteractionEnabled"] != nil
                && settings?.isTextInteractionEnabled != newSettings.isTextInteractionEnabled
            {
                configuration.preferences.isTextInteractionEnabled =
                    newSettings.isTextInteractionEnabled
            }
            if newSettingsMap["upgradeKnownHostsToHTTPS"] != nil
                && settings?.upgradeKnownHostsToHTTPS != newSettings.upgradeKnownHostsToHTTPS
            {
                configuration.upgradeKnownHostsToHTTPS = newSettings.upgradeKnownHostsToHTTPS
            }
            if newSettingsMap["underPageBackgroundColor"] != nil
                && settings?.underPageBackgroundColor != newSettings.underPageBackgroundColor
                && newSettings.underPageBackgroundColor != nil
                && !newSettings.underPageBackgroundColor!.isEmpty
            {
                self.underPageBackgroundColor = NSColor(
                    hexString: newSettings.underPageBackgroundColor!)
            }
        }

        if #available(macOS 14.0, *) {
            if newSettingsMap["isInspectable"] != nil
                && settings?.isInspectable != newSettings.isInspectable
            {
                self.isInspectable = newSettings.isInspectable
            }
            if newSettingsMap["shouldPrintBackgrounds"] != nil
                && settings?.shouldPrintBackgrounds != newSettings.shouldPrintBackgrounds
            {
                configuration.preferences.shouldPrintBackgrounds =
                    newSettings.shouldPrintBackgrounds
            }
        }

        if newSettingsMap["clearCache"] != nil && newSettings.clearCache {
            clearCache()
        }

        // #338: compile `contentBlockers` into a WKContentRuleList and add it
        // to the WebView configuration, mirroring the iOS updateSettings
        // branch — without this the setting is decoded but silently inert.
        if newSettingsMap["contentBlockers"] != nil {
            applyContentBlockers(newSettings.contentBlockers)
        }

        self.settings = newSettings
    }

    // MARK: - Content blockers (issue #338)

    ///Serializes WKContentRuleList compilations: the completion of a stale
    ///compilation must not re-add rules that a newer settings update removed.
    private var contentRuleListCompileToken = 0

    ///True while the latest `contentBlockers` compilation is in flight; the
    ///initial load is held back until it settles.
    private var isCompilingContentRuleLists = false

    ///The initial load, held while `isCompilingContentRuleLists` is true.
    private var pendingContentRuleListLoad: (() -> Void)?

    ///Compiles `contentBlockers` into a WKContentRuleList and adds it to the
    ///configuration's userContentController, mirroring the iOS
    ///updateSettings branch (#338). Compilation is asynchronous; loads routed
    ///through `loadAfterContentRuleLists` wait for it to settle.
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
                forIdentifier: "ContentBlockingRules",
                encodedContentRuleList: blockRules
            ) { [weak self] (contentRuleList, error) in
                DispatchQueue.main.async {
                    guard let self = self, token == self.contentRuleListCompileToken else {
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
    ///a navigation never starts before the rules it must obey are installed.
    func loadAfterContentRuleLists(_ load: @escaping () -> Void) {
        if isCompilingContentRuleLists {
            pendingContentRuleListLoad = load
            return
        }
        load()
    }

    func clearCache() {
        let dataTypes = WKWebsiteDataStore.allWebsiteDataTypes()
        let date = Date(timeIntervalSince1970: 0)
        configuration.websiteDataStore.removeData(
            ofTypes: dataTypes, modifiedSince: date, completionHandler: {})
    }

    public func webView(
        _ webView: WKWebView, didStartProvisionalNavigation navigation: WKNavigation!
    ) {
        channel?.invokeMethod("onLoadStart", arguments: ["url": webView.url?.absoluteString])
    }

    public func webView(_ webView: WKWebView, didFinish navigation: WKNavigation!) {
        debugLog("ON_LOAD_STOP url=\(webView.url?.absoluteString ?? "nil")")
        InAppWebView.credentialsProposed = []
        channel?.invokeMethod("onLoadStop", arguments: ["url": webView.url?.absoluteString])
    }

    public func webView(
        _ webView: WKWebView, didCommit navigation: WKNavigation!
    ) {
        // onPageCommitVisible (#197) — fires when the page is first painted.
        channel?.invokeMethod("onPageCommitVisible", arguments: ["url": webView.url?.absoluteString])
    }

    public func webView(
        _ webView: WKWebView,
        didReceiveServerRedirectForProvisionalNavigation navigation: WKNavigation!
    ) {
        // onDidReceiveServerRedirectForProvisionalNavigation (#197).
        channel?.invokeMethod(
            "onDidReceiveServerRedirectForProvisionalNavigation", arguments: [:])
    }

    public func webView(
        _ webView: WKWebView, didFail navigation: WKNavigation!, withError error: Error
    ) {
        InAppWebView.credentialsProposed = []
        onReceivedError(error: error)
    }

    public func webView(
        _ webView: WKWebView, didFailProvisionalNavigation navigation: WKNavigation!,
        withError error: Error
    ) {
        InAppWebView.credentialsProposed = []
        onReceivedError(error: error)
    }

    private func onReceivedError(error: Error) {
        var arguments: [String: Any] = [:]
        arguments["url"] = self.url?.absoluteString
        arguments["code"] = (error as NSError).code
        arguments["message"] = error.localizedDescription
        channel?.invokeMethod("onReceivedError", arguments: arguments)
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
                        completionHandler(.performDefaultHandling, nil)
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

            runCallback()
        } else if challenge.protectionSpace.authenticationMethod
            == NSURLAuthenticationMethodServerTrust
        {
            guard let serverTrust = challenge.protectionSpace.serverTrust else {
                completionHandler(.performDefaultHandling, nil)
                return
            }

            if let scheme = challenge.protectionSpace.protocol, scheme == "https" {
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

            runCallback()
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

            runCallback()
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
                let identityPointer: AnyObject? = certEntry["identity"]
                let secIdentityRef: SecIdentity = (identityPointer as! SecIdentity?)!
                let trustPointer: AnyObject? = certEntry["trust"]
                let trustRef: SecTrust = trustPointer as! SecTrust
                let chainPointer: AnyObject? = certEntry["chain"]
                identityAndTrust = IdentityAndTrust(
                    identityRef: secIdentityRef, trust: trustRef, certArray: chainPointer!)
            }
        } else {
            print("Security Error: " + securityError.description)
        }
        return identityAndTrust
    }


    public func webViewWebContentProcessDidTerminate(_ webView: WKWebView) {
        channel?.invokeMethod("onWebContentProcessDidTerminate", arguments: [:])
        // Auto-reload to recover from the content-process termination.
        // Mirrors the iOS implementation (issue #154) so apps get a sensible
        // default recovery while still receiving the Dart-side callback first.
        DispatchQueue.main.asyncAfter(deadline: .now() + 0.5) { [weak self] in
            guard let self = self, !self.isDisposed else { return }
            self.reload()
        }
    }

    // Internal fallback for direct registration. Every zikzak macOS handler is
    // registered via WeakScriptMessageHandler, which calls the sanitized variant
    // below after defensively deserializing the body (#309).
    /// Reply-capable passkey bridge entry (macOS 12+). WebKit delivers the
    /// reply to the frame that posted the message, which is what makes
    /// iframe ceremonies (ASC's idmsa.apple.com passkey widget) resolvable;
    /// the legacy `callHandler` path answers with a main-frame
    /// `evaluateJavaScript` and the iframe's promise hangs until the RP
    /// page times out into its generic "browser needs to be updated" banner.
    @available(macOS 12.0, *)
    public func userContentController(
        _ userContentController: WKUserContentController, didReceive message: WKScriptMessage,
        replyHandler: @escaping (Any?, String?) -> Void
    ) {
        // #309 — this is a reply-capable entry point registered under a name
        // ANY page can post to, so it owes the same defensive read of
        // `message.body` as every plain handler: one touch, inside the ObjC
        // exception boundary, with non-cloneable values stringified. Reading
        // the body directly here re-opened the exact crash #309 contains (a
        // page posting a `DOMException` SIGSEGVs inside
        // `CloneDeserializer::readDOMException`).
        let (body, deserializationError) =
            WeakScriptMessageHandler.defensivelyDeserializeBody(of: message)
        if let deserializationError {
            replyHandler(
                PasskeyBridge.errorResult(name: "SecurityError", message: deserializationError), nil)
            return
        }
        let payload = body as? [String: Any] ?? [:]
        let argsJson: String
        if let data = try? JSONSerialization.data(withJSONObject: [payload]) {
            argsJson = String(data: data, encoding: .utf8) ?? "[{}]"
        } else {
            argsJson = "[{}]"
        }
        // The handler is registered unconditionally, but `passkeyBridge` only
        // exists when the creation-time gate armed it (`passkeysGateResult`).
        // A disarmed webview used to drop the reply on the floor and hang the
        // page's `postMessage` promise forever; answer with a DOMException-shaped
        // error the shim rejects, the same way the bridge reports a refusal.
        guard let passkeyBridge else {
            replyHandler(
                PasskeyBridge.errorResult(
                    name: "NotAllowedError", message: "Passkey bridge is not armed."),
                nil)
            return
        }
        let caller = PasskeyCallerContext.from(frameInfo: message.frameInfo, mainFrameURL: self.url)
        PasskeyBridge.pkDebug("[PKDBG] reply-handler entry: caller="
            + (caller.map { "origin=\($0.origin) topOrigin=\($0.topOrigin ?? "nil") crossOrigin=\($0.crossOrigin)" } ?? "nil"))
        passkeyBridge.handleCall(argsJson: argsJson, caller: caller) { result in
            replyHandler(result, nil)
        }
    }

    public func userContentController(
        _ userContentController: WKUserContentController, didReceive message: WKScriptMessage
    ) {
        let (sanitizedBody, deserializationError) = WeakScriptMessageHandler.defensivelyDeserializeBody(of: message)
        self.userContentController(
            userContentController, didReceive: message,
            sanitizedBody: sanitizedBody, deserializationError: deserializationError)
    }

    /// #309 — the only body-consuming entry point on macOS. The body arrives
    /// already deserialized defensively by `WeakScriptMessageHandler`:
    /// - an ObjC exception boundary contained any WebKit deserialization
    ///   exception (`deserializationError != nil`), reported to Dart as a
    ///   normal string error below;
    /// - non-cloneable values were converted to their string representation,
    ///   so the Flutter standard message codec can always encode the payload.
    public func userContentController(
        _ userContentController: WKUserContentController,
        didReceive message: WKScriptMessage,
        sanitizedBody: Any,
        deserializationError: String?
    ) {
        if let deserializationError = deserializationError {
            // #309 — report as a normal string error instead of crashing.
            channel?.invokeMethod("onConsoleMessage", arguments: [
                "message": "[ZikzakInAppWebView] \(deserializationError)",
                "messageLevel": 3,  // ERROR
            ])
        }
        if message.name == "consoleHandler", let body = sanitizedBody as? [String: Any] {
            var arguments: [String: Any] = [:]
            arguments["message"] = (body["message"] as? String) ?? ""

            var level = 1  // LOG
            if let messageLevel = body["messageLevel"] as? String {
                switch messageLevel {
                case "LOG":
                    level = 1
                case "DEBUG":
                    level = 4
                case "ERROR":
                    level = 3
                case "INFO":
                    level = 1
                case "WARNING":
                    level = 2
                default:
                    level = 1
                }
            }
            arguments["messageLevel"] = level
            channel?.invokeMethod("onConsoleMessage", arguments: arguments)
        } else if message.name == "callHandler",
            let bodyString = sanitizedBody as? String,
            let bodyData = bodyString.data(using: .utf8),
            let body = try? JSONSerialization.jsonObject(with: bodyData) as? [String: Any]
        {
            let handlerName = body["handlerName"] as? String ?? ""
            if handlerName == "onPrintRequest" {
                let url = self.url
                let settings = PrintJobSettings()
                settings.handledByClient = true
                if let printJobId = printCurrentPage(settings: settings) {
                    channel?.invokeMethod("onPrintRequest", arguments: [
                        "url": url?.absoluteString,
                        "printJobId": printJobId
                    ]) { (result) in
                        if let handledByClient = result as? Bool, !handledByClient {
                            if let printJob = self.plugin?.printJobManager?.jobs[printJobId] {
                                printJob?.dispose()
                            }
                        }
                    }
                }
                return
            }
            if handlerName == "NotificationBridge" {
                // Issue #478: Web Notifications are delivered natively
                // (UNUserNotificationCenter), never round-tripped to Dart for
                // delivery. The shim's requestPermission/show calls resolve
                // here; taps arrive separately as onNotificationTap.
                let _callHandlerID = body["_callHandlerID"] as? Int64 ?? 0
                let args = body["args"] as? String ?? "[]"
                let origin =
                    "\(message.frameInfo.securityOrigin.protocol)://"
                    + "\(message.frameInfo.securityOrigin.host)"
                    + (message.frameInfo.securityOrigin.port != 0
                        ? ":" + String(message.frameInfo.securityOrigin.port)
                        : "")
                let bridge = notificationBridge(forOrigin: origin)
                bridge.handleCall(argsJson: args) { [weak self] result in
                    guard let self = self else { return }
                    let jsonData =
                        (try? JSONSerialization.data(withJSONObject: result))
                        ?? Data("{}".utf8)
                    let json = String(data: jsonData, encoding: .utf8) ?? "{}"
                    // The getNotificationSettings / center.add / requestAuthorization
                    // completions arrive on a background queue, but
                    // evaluateJavaScript is a main-thread WKWebView API — dispatch
                    // the resolve onto the main queue (the PasskeyBridge path is
                    // already main-thread by way of its ASAuthorization callbacks).
                    DispatchQueue.main.async {
                        self.evaluateJavaScript(
                            """
                                if(window.\(JAVASCRIPT_BRIDGE_NAME)[\(_callHandlerID)] != null) {
                                    window.\(JAVASCRIPT_BRIDGE_NAME)[\(_callHandlerID)].resolve(\(json));
                                    delete window.\(JAVASCRIPT_BRIDGE_NAME)[\(_callHandlerID)];
                                }
                            """, completionHandler: nil)
                    }
                }
                return
            }
            if handlerName == "PasskeyBridge" {
                // Issue #358: WebAuthn/passkey ceremonies are handled
                // natively (ASAuthorizationController), never round-tripped
                // to Dart. The bridge always RESOLVES the JS promise — the
                // shim converts {"ok": false, error: {name, message}} into
                // a DOMException so the WebAuthn error names survive.
                // Issue #446: the ceremony must sign the origin of the frame
                // that actually called it, not the origin AuthenticationServices
                // derives from the relying-party identifier. WebKit reports the
                // calling frame on the message itself, so the page cannot
                // substitute an origin of its own choosing.
                let _callHandlerID = body["_callHandlerID"] as? Int64 ?? 0
                let args = body["args"] as? String ?? "[]"
                let caller = PasskeyCallerContext.from(
                    frameInfo: message.frameInfo, mainFrameURL: self.url)
                PasskeyBridge.pkDebug("[PKDBG] script-message entry: bridge=\(passkeyBridge != nil) caller="
                    + (caller.map { "origin=\($0.origin) topOrigin=\($0.topOrigin ?? "nil") crossOrigin=\($0.crossOrigin)" } ?? "nil"))
                passkeyBridge?.handleCall(argsJson: args, caller: caller) { [weak self] result in
                    guard let self = self else { return }
                    let jsonData =
                        (try? JSONSerialization.data(withJSONObject: result))
                        ?? Data("{}".utf8)
                    let json = String(data: jsonData, encoding: .utf8) ?? "{}"
                    self.evaluateJavaScript(
                        """
                            if(window.\(JAVASCRIPT_BRIDGE_NAME)[\(_callHandlerID)] != null) {
                                window.\(JAVASCRIPT_BRIDGE_NAME)[\(_callHandlerID)].resolve(\(json));
                                delete window.\(JAVASCRIPT_BRIDGE_NAME)[\(_callHandlerID)];
                            }
                        """, completionHandler: nil)
                }
                return
            }
            let _callHandlerID = body["_callHandlerID"] as? Int64 ?? 0
            let args = body["args"] as? String ?? ""

            channel?.invokeMethod(
                "callHandler",
                arguments: [
                    "handlerName": handlerName,
                    "args": args,
                ]
            ) { (result) in
                if let error = result as? FlutterError {
                    let escapedError =
                        error.message?.replacingOccurrences(of: "'", with: "\\\\'")
                        ?? "Unknown error"
                    self.evaluateJavaScript(
                        """
                            if(window.\(JAVASCRIPT_BRIDGE_NAME)[\(_callHandlerID)] != null) {
                                window.\(JAVASCRIPT_BRIDGE_NAME)[\(_callHandlerID)].reject(new Error('\(escapedError)'));
                                delete window.\(JAVASCRIPT_BRIDGE_NAME)[\(_callHandlerID)];
                            }
                        """, completionHandler: nil)
                } else if FlutterMethodNotImplemented.isEqual(to: result) {
                    self.evaluateJavaScript(
                        """
                            if(window.\(JAVASCRIPT_BRIDGE_NAME)[\(_callHandlerID)] != null) {
                                window.\(JAVASCRIPT_BRIDGE_NAME)[\(_callHandlerID)].reject(new Error('Method not implemented'));
                                delete window.\(JAVASCRIPT_BRIDGE_NAME)[\(_callHandlerID)];
                            }
                        """, completionHandler: nil)
                } else {
                    // Dart's callHandler implementation already returns the callback value
                    // encoded with jsonEncode. Re-encoding this String with
                    // JSONSerialization crashes for top-level fragments (for example
                    // null) and would also change the value's JavaScript semantics.
                    let json = result as? String ?? "null"
#if DEBUG
                    let resultType = result.map {
                        String(describing: type(of: $0))
                    } ?? "nil"
                    print(
                        "[ZikzakInAppWebView][JSBridge] handler=\(handlerName) "
                            + "resultType=\(resultType) jsonLength=\(json.utf8.count) "
                            + "fallbackToNull=\(result != nil && !(result is String))"
                    )
#endif
                    self.evaluateJavaScript(
                        """
                            if(window.\(JAVASCRIPT_BRIDGE_NAME)[\(_callHandlerID)] != null) {
                                window.\(JAVASCRIPT_BRIDGE_NAME)[\(_callHandlerID)].resolve(\(json));
                                delete window.\(JAVASCRIPT_BRIDGE_NAME)[\(_callHandlerID)];
                            }
                        """, completionHandler: nil)
                }
            }
        } else if message.name == "onFindResultReceived", let body = sanitizedBody as? [String: Any]
        {
            findInteractionChannel?.invokeMethod("onFindResultReceived", arguments: body)
        } else if message.name == "onWebMessagePortMessageReceived",
            let body = sanitizedBody as? [String: Any],
            let webMessageChannelId = body["webMessageChannelId"] as? String,
            let index = body["index"] as? Int64
        {
            // WebMessageChannel port message (#197).
            if let wmc = webMessageChannels[webMessageChannelId] {
                var messageData: Any? = nil
                var messageType = WebMessageType.string
                if let msg = body["message"] as? [String: Any] {
                    messageData = msg["data"]
                    if let typeInt = msg["type"] as? Int,
                       let type = WebMessageType(rawValue: typeInt)
                    {
                        messageType = type
                    }
                }
                let webMessage = WebMessage(data: messageData, type: messageType, ports: nil)
                wmc.channelDelegate?.onMessage(message: webMessage, index: index)
            }
        } else if message.name == "onWebMessageListenerPostMessageReceived",
            let body = sanitizedBody as? [String: Any],
            let jsObjectName = body["jsObjectName"] as? String
        {
            // WebMessageListener page→Dart message (#197).
            for (_, wml) in webMessageListeners {
                if wml.jsObjectName == jsObjectName {
                    var messageData: Any? = nil
                    var messageType = WebMessageType.string
                    if let msg = body["message"] as? [String: Any] {
                        messageData = msg["data"]
                        if let typeInt = msg["type"] as? Int,
                           let type = WebMessageType(rawValue: typeInt)
                        {
                            messageType = type
                        }
                    }
                    let webMessage = WebMessage(data: messageData, type: messageType, ports: nil)
                    wml.channelDelegate?.onPostMessage(message: webMessage)
                    break
                }
            }
        } else if message.name == "onScrollChangedReceived", let body = sanitizedBody as? [String: Any] {
            // onScrollChanged / onContentSizeChanged / onOverScrolled (#197).
            let x = body["x"] as? Int ?? 0
            let y = body["y"] as? Int ?? 0
            let contentWidth = body["contentWidth"] as? Int ?? 0
            let contentHeight = body["contentHeight"] as? Int ?? 0
            let viewportWidth = body["viewportWidth"] as? Int ?? 0
            let viewportHeight = body["viewportHeight"] as? Int ?? 0

            channel?.invokeMethod("onScrollChanged", arguments: ["x": x, "y": y])

            let newContentSize = NSSize(width: contentWidth, height: contentHeight)
            if Int(newContentSize.width) != Int(lastNotifiedContentSize.width)
                || Int(newContentSize.height) != Int(lastNotifiedContentSize.height)
            {
                let oldContentSize = lastNotifiedContentSize
                lastNotifiedContentSize = newContentSize
                channel?.invokeMethod(
                    "onContentSizeChanged",
                    arguments: [
                        "oldContentSize": ["width": oldContentSize.width, "height": oldContentSize.height],
                        "newContentSize": ["width": newContentSize.width, "height": newContentSize.height],
                    ])
            }

            // onOverScrolled — fire when reaching an edge.
            let clampedX = x <= 0 || (contentWidth > 0 && x + viewportWidth >= contentWidth)
            let clampedY = y <= 0 || (contentHeight > 0 && y + viewportHeight >= contentHeight)
            if clampedX || clampedY {
                channel?.invokeMethod(
                    "onOverScrolled",
                    arguments: [
                        "x": x, "y": y, "clampedX": clampedX, "clampedY": clampedY,
                    ])
            }
            lastScrollX = x
            lastScrollY = y
        }
    }

    /// Tracked for `onContentSizeChanged` (debounced via JS observer).
    private var lastNotifiedContentSize: NSSize = .zero

    // MARK: - Right-click → onLongPressHitTestResult (#197)

    public override func rightMouseDown(with event: NSEvent) {
        let point = convert(event.locationInWindow, from: nil)
        lastRightClickPoint = point
        let x = Int(point.x)
        let y = Int(point.y)
        self.evaluateJavaScript(hitTestJS(x: x, y: y)) { (value, _) in
            if let map = value as? [String: Any?],
               let hitTestResult = HitTestResult.fromMap(map: map)
            {
                self.channel?.invokeMethod(
                    "onLongPressHitTestResult", arguments: hitTestResult.toMap())
            } else {
                self.channel?.invokeMethod(
                    "onLongPressHitTestResult",
                    arguments: HitTestResult(type: .unknownType, extra: nil).toMap())
            }
        }
        // Do NOT call super — we don't want the default context menu to appear
        // for the web content (the Dart side manages context menus). However,
        // if no Dart handler is registered the page loses right-click entirely,
        // so we forward to super to keep the native menu as a fallback.
        super.rightMouseDown(with: event)
    }

    /// Dispatches a trusted keyDown/keyUp pair to this WebView so React /
    /// ProseMirror editors (which ignore untrusted, JS-synthesized key events)
    /// receive a real Enter / Backspace. Called from the Dart side via the
    /// `pressKey` channel method (Puppeteer `keyboard.press`). Delivering the
    /// event through the responder's `keyDown:` (not `dispatchEvent`) makes
    /// WebKit treat it as a trusted, user-initiated key event.
    func pressKey(keyCode: UInt16, characters: String) {
        guard let down = NSEvent.keyEvent(
            with: .keyDown,
            location: .zero,
            modifierFlags: [],
            timestamp: 0,
            windowNumber: 0,
            context: nil,
            characters: characters,
            charactersIgnoringModifiers: characters,
            isARepeat: false,
            keyCode: keyCode
        ), let up = NSEvent.keyEvent(
            with: .keyUp,
            location: .zero,
            modifierFlags: [],
            timestamp: 0,
            windowNumber: 0,
            context: nil,
            characters: characters,
            charactersIgnoringModifiers: characters,
            isARepeat: false,
            keyCode: keyCode
        ) else { return }
        self.keyDown(with: down)
        self.keyUp(with: up)
    }

    public func handleFindInteraction(_ call: FlutterMethodCall, result: @escaping FlutterResult) {
        switch call.method {
        case "findAll":
            if let args = call.arguments as? [String: Any], let find = args["find"] as? String {
                let js = "window.\(JAVASCRIPT_BRIDGE_NAME)._findAllAsync('\(find)');"
                self.evaluateJavaScript(js, completionHandler: nil)
            }
            result(true)
        case "findNext":
            if let args = call.arguments as? [String: Any], let forward = args["forward"] as? Bool {
                let js = "window.\(JAVASCRIPT_BRIDGE_NAME)._findNext(\(forward));"
                self.evaluateJavaScript(js, completionHandler: nil)
            }
            result(true)
        case "clearMatches":
            let js = "window.\(JAVASCRIPT_BRIDGE_NAME)._clearMatches();"
            self.evaluateJavaScript(js, completionHandler: nil)
            result(true)
        case "setSearchText":
            if let args = call.arguments as? [String: Any],
                let searchText = args["searchText"] as? String
            {
                self.searchText = searchText
            }
            result(true)
        case "getSearchText":
            result(self.searchText)
        default:
            result(FlutterMethodNotImplemented)
        }
    }

    public func webView(
        _ webView: WKWebView, decidePolicyFor navigationAction: WKNavigationAction,
        decisionHandler: @escaping (WKNavigationActionPolicy) -> Void
    ) {
        var arguments: [String: Any] = [:]
        let request: [String: Any] = [
            "url": navigationAction.request.url?.absoluteString ?? "",
            "method": navigationAction.request.httpMethod ?? "GET",
            "headers": navigationAction.request.allHTTPHeaderFields ?? [:],
        ]
        // body is skipped for now

        // KVC-backed read (issue #327 class): the target frame's request and
        // security origin go through the same nil-safe accessor as
        // sourceFrame, instead of direct member access.
        let targetFrame = WKNavigationAction.frameMap(navigationAction.targetFrame)

        arguments["navigationAction"] = [
            "request": request,
            "isForMainFrame": navigationAction.targetFrame?.isMainFrame ?? false,
            "hasGesture": navigationAction.navigationType == .linkActivated
                || navigationAction.navigationType == .formSubmitted,
            "isRedirect": false,
            "navigationType": navigationAction.navigationType.rawValue,
            // KVC-backed read (issue #327): nil when WebKit hands a nil
            // runtime frame, instead of trapping the unconditional bridge.
            "sourceFrame": navigationAction.sourceFrameMap(),
            "targetFrame": targetFrame,
        ]

        // Honor `useShouldOverrideUrlLoading` opt-in (mirrors iOS). When the
        // Dart side has not enabled the callback, fall through to the default
        // `.allow` policy without round-tripping through the method channel.
        let useShouldOverrideUrlLoading =
            (settings?.useShouldOverrideUrlLoading == true)
        guard useShouldOverrideUrlLoading else {
            decisionHandler(.allow)
            return
        }

        guard let channel = self.channel else {
            decisionHandler(.allow)
            return
        }

        // Await the Dart-side `shouldOverrideUrlLoading` callback before
        // resolving the navigation policy. Previously this was invoked
        // fire-and-forget and `decisionHandler(.allow)` was called
        // unconditionally, so the user's `NavigationActionPolicy.CANCEL`
        // (e.g. to block `intent:` or custom schemes) was silently ignored.
        //
        // The Dart handler returns the `NavigationActionPolicy` native int:
        //   0 = CANCEL, 1 = ALLOW, 2 = DOWNLOAD (macOS 11.3+ — hands the
        //   navigation to WebKit's download pipeline; the WKDownloadDelegate
        //   methods below dispatch `onDownloadStartRequest`).
        var decisionHandlerCalled = false
        let resolvePolicy: (WKNavigationActionPolicy) -> Void = { policy in
            guard !decisionHandlerCalled else { return }
            decisionHandlerCalled = true
            decisionHandler(policy)
        }

        channel.invokeMethod(
            "shouldOverrideUrlLoading",
            arguments: arguments
        ) { result in
            let policy: WKNavigationActionPolicy
            if let action = result as? Int {
                switch action {
                case 1:
                    policy = .allow
                case 2:
                    // 2 = DOWNLOAD: honor the user's intent instead of
                    // silently downgrading to CANCEL (#339).
                    policy = .download
                case 0:
                    // 0 = CANCEL: never silently allow a navigation the
                    // user explicitly tried to block.
                    policy = .cancel
                default:
                    policy = .cancel
                }
            } else if let action = result as? NSNumber {
                // The Flutter channel may surface the int as NSNumber on
                // macOS. Normalize before comparing.
                switch action.intValue {
                case 1: policy = .allow
                case 2: policy = .download
                default: policy = .cancel
                }
            } else {
                // Dart side returns ALLOW (1) when no callback is registered
                // and CANCEL (0) when the callback returns null. Any other
                // shape is treated as a safe-default CANCEL so a buggy
                // handler can never accidentally allow a blocked scheme.
                policy = .cancel
            }
            resolvePolicy(policy)
        }
    }

    public func webView(
        _ webView: WKWebView, decidePolicyFor navigationResponse: WKNavigationResponse,
        decisionHandler: @escaping (WKNavigationResponsePolicy) -> Void
    ) {
        if let response = navigationResponse.response as? HTTPURLResponse,
            response.statusCode >= 400
        {
            var arguments: [String: Any] = [:]
            arguments["request"] = [
                "url": response.url?.absoluteString ?? ""
            ]
            arguments["errorResponse"] = [
                "statusCode": response.statusCode,
                "reasonPhrase": HTTPURLResponse.localizedString(forStatusCode: response.statusCode),
                "headers": response.allHeaderFields,
            ]
            channel?.invokeMethod("onReceivedHttpError", arguments: arguments)
        }

        // Download detection (#339, mirrors iOS): when the response cannot be
        // shown by the WebView and `useOnDownloadStart` is enabled, hand the
        // navigation to WebKit's download pipeline. The WKDownloadDelegate
        // methods below then dispatch `onDownloadStartRequest` and cancel the
        // native download so the Dart side can stream the bytes itself.
        // `WKNavigationResponsePolicy.download` (macOS 11.3+) and
        // `canShowMIMEType` (macOS 10.15+) are both below the macOS 12.0
        // platform floor of this package, so no availability guard is needed.
        if let useOnDownloadStart = settings?.useOnDownloadStart, useOnDownloadStart {
            if !navigationResponse.canShowMIMEType {
                decisionHandler(.download)
                return
            }

            // A response the WebView CAN show must render (#374): WebKit
            // renders `application/json`, `image/*`, `application/pdf` and
            // friends, so classifying by the MIME type alone cancelled every
            // main-frame navigation whose type did not start with `text/`.
            // The only header that turns a displayable navigation into a
            // download is `Content-Disposition: attachment`.
            let httpResponse = navigationResponse.response as? HTTPURLResponse
            let disposition = httpResponse?.value(forHTTPHeaderField: "Content-Disposition")
            // Only the disposition TYPE decides attachment vs inline: the
            // parameters (`filename=`, `size=`, the RFC 5987 `filename*=`)
            // are arbitrary text, so `inline; filename="attachment.pdf"`
            // must still render.
            let dispositionType = disposition?
                .split(separator: ";", maxSplits: 1, omittingEmptySubsequences: true)
                .first?
                .trimmingCharacters(in: .whitespaces)
                .lowercased()
            let isAttachment = dispositionType == "attachment"
            if let url = navigationResponse.response.url,
                navigationResponse.isForMainFrame,
                url.scheme != "file",
                isAttachment
            {
                // URLResponse.suggestedFilename is `String?` on macOS,
                // so unwrap it first: a nil name is "unknown", which the
                // empty check below maps to nil just like "".
                let suggestedFilename = navigationResponse.response.suggestedFilename ?? ""
                let downloadStartRequest = DownloadStartRequest(
                    url: url.absoluteString,
                    userAgent: nil,
                    contentDisposition: disposition,
                    mimeType: navigationResponse.response.mimeType,
                    contentLength: navigationResponse.response.expectedContentLength,
                    suggestedFilename: suggestedFilename.isEmpty
                        ? nil
                        : suggestedFilename,
                    textEncodingName: navigationResponse.response.textEncodingName)
                channelDelegate?.onDownloadStartRequest(request: downloadStartRequest)
                decisionHandler(.cancel)
                return
            }
        }

        decisionHandler(.allow)
    }

    // NOTE (#339 review): currently unreachable — WebKit invokes this
    // destination callback only when the app sets `download.delegate` inside
    // the `didBecome` handoff, and both handoffs below keep it `nil`
    // (verbatim iOS-master parity). The `didBecome` handoffs are therefore
    // the sole dispatch points, and the native download is cancelled by
    // WebKit's nil-delegate no-destination behavior. Do NOT set
    // `download.delegate = self` without also moving the dispatch out of the
    // `didBecome` handoffs into this callback, or the event fires twice.
    public func download(
        _ download: WKDownload, decideDestinationUsing response: URLResponse,
        suggestedFilename: String, completionHandler: @escaping (URL?) -> Void
    ) {
        if let url = response.url, let useOnDownloadStart = settings?.useOnDownloadStart,
            useOnDownloadStart
        {
            // Every response-stage dispatch reports the same header, or the
            // consumer cannot tell an attachment from an inline render.
            let disposition = (response as? HTTPURLResponse)?
                .value(forHTTPHeaderField: "Content-Disposition")
            let downloadStartRequest = DownloadStartRequest(
                url: url.absoluteString,
                userAgent: nil,
                contentDisposition: disposition,
                mimeType: response.mimeType,
                contentLength: response.expectedContentLength,
                suggestedFilename: suggestedFilename.isEmpty
                    ? nil
                    : suggestedFilename,
                textEncodingName: response.textEncodingName)
            channelDelegate?.onDownloadStartRequest(request: downloadStartRequest)
        }
        download.delegate = nil
        // cancel the download — the Dart side owns the bytes (#339)
        completionHandler(nil)
    }

    public func webView(
        _ webView: WKWebView, navigationResponse: WKNavigationResponse,
        didBecome download: WKDownload
    ) {
        let response = navigationResponse.response
        // Same optional unwrap as the mime-type path above: `String?` on
        // macOS, and a nil name is "unknown" rather than a blank save name.
        let suggestedFilename = response.suggestedFilename ?? ""
        if let url = response.url, let useOnDownloadStart = settings?.useOnDownloadStart,
            useOnDownloadStart
        {
            // The canonical attachment case (`application/octet-stream`,
            // `application/zip`) reaches the download pipeline through THIS
            // handoff, so the header that justified the download has to be
            // reported here too.
            let disposition = (response as? HTTPURLResponse)?
                .value(forHTTPHeaderField: "Content-Disposition")
            let downloadStartRequest = DownloadStartRequest(
                url: url.absoluteString,
                userAgent: nil,
                contentDisposition: disposition,
                mimeType: response.mimeType,
                contentLength: response.expectedContentLength,
                suggestedFilename: suggestedFilename.isEmpty
                    ? nil
                    : suggestedFilename,
                textEncodingName: response.textEncodingName)
            channelDelegate?.onDownloadStartRequest(request: downloadStartRequest)
        }
        download.delegate = nil
    }

    // Action-stage download handoff (#339 review): when
    // `shouldOverrideUrlLoading` resolves `.download` (policy 2), WebKit
    // invokes THIS `didBecome` variant — not the navigationResponse one
    // above — and creates the download with no destination. Without this
    // method nothing dispatched the event on that path and the
    // delegate-less download was dropped, matching the old `.cancel`.
    // There is no URLResponse at the action stage, so mime and length are
    // unknown here (-1 is URLResponse's "unknown length" sentinel); the
    // filename is derived from the URL path. iOS omits this variant
    // (upstream-shaped); macOS implements it because its Dart API exposes
    // policy 2.
    public func webView(
        _ webView: WKWebView, navigationAction: WKNavigationAction,
        didBecome download: WKDownload
    ) {
        let request = navigationAction.request
        if let url = request.url, let useOnDownloadStart = settings?.useOnDownloadStart,
            useOnDownloadStart
        {
            channelDelegate?.onDownloadStartRequest(request: DownloadStartRequest(
                url: url.absoluteString,
                userAgent: nil,
                contentDisposition: nil,
                mimeType: nil,
                contentLength: -1,
                suggestedFilename: url.lastPathComponent.isEmpty
                    ? nil
                    : url.lastPathComponent,
                textEncodingName: nil))
        }
        download.delegate = nil
    }

    public func webView(
        _ webView: WKWebView,
        createWebViewWith configuration: WKWebViewConfiguration,
        for navigationAction: WKNavigationAction,
        windowFeatures: WKWindowFeatures
    ) -> WKWebView? {
        guard let settings = settings, settings.javaScriptCanOpenWindowsAutomatically else {
            return nil
        }

        let windowId = InAppWebView.windowIdCount
        InAppWebView.windowIdCount += 1

        let frame = NSRect(
            x: 0,
            y: 0,
            width: CGFloat(windowFeatures.width?.doubleValue ?? 800),
            height: CGFloat(windowFeatures.height?.doubleValue ?? 600)
        )

        let popupWebView = InAppWebView(frame: frame, configuration: configuration)
        popupWebView.windowId = windowId
        popupWebView.settings = settings
        popupWebView.navigationDelegate = popupWebView
        popupWebView.uiDelegate = popupWebView
        popupWebView.opener = self

        // CRITICAL: On macOS, a popup WKWebView MUST be hosted in an NSWindow
        // before WebKit will start any navigation. An off-screen window is
        // enough to satisfy this requirement; it is closed when the popup is
        // reparented into a Flutter platform view.
        let window = NSWindow(
            contentRect: frame,
            styleMask: [],
            backing: .buffered,
            defer: false
        )
        // CRITICAL: prevent the window from releasing its contentView (the
        // popup webview) when closed during reparenting. The default
        // isReleasedWhenClosed=true would over-release the webview that
        // WebKit still owns, causing a SIGSEGV in objc_release.
        window.isReleasedWhenClosed = false
        window.contentView = popupWebView
        popupWebView.popupWindow = window

        InAppWebView.windowWebViews[windowId] = popupWebView

        // Build the same CreateWindowAction map the iOS implementation sends
        // (see CreateWindowAction.toMap() / WKNavigationAction.toMap()).
        // KVC-backed read (issue #327): nil when WebKit hands a nil runtime
        // frame, instead of trapping the unconditional bridge.
        let sourceFrame = navigationAction.sourceFrameMap()
        // KVC-backed read (issue #327 class): the target frame's request and
        // security origin go through the same nil-safe accessor as
        // sourceFrame, instead of direct member access.
        let targetFrame = WKNavigationAction.frameMap(navigationAction.targetFrame)

        let createWindowAction: [String: Any?] = [
            "request": navigationAction.request.toMap(),
            "isForMainFrame": navigationAction.targetFrame?.isMainFrame ?? false,
            "hasGesture": navigationAction.navigationType == .linkActivated
                || navigationAction.navigationType == .formSubmitted,
            "isRedirect": false,
            "navigationType": navigationAction.navigationType.rawValue,
            "sourceFrame": sourceFrame,
            "targetFrame": targetFrame,
            "windowId": windowId,
            "windowFeatures": [
                "allowsResizing": windowFeatures.allowsResizing,
                "height": windowFeatures.height,
                "menuBarVisibility": windowFeatures.menuBarVisibility,
                "statusBarVisibility": windowFeatures.statusBarVisibility,
                "toolbarsVisibility": windowFeatures.toolbarsVisibility,
                "width": windowFeatures.width,
                "x": windowFeatures.x,
                "y": windowFeatures.y,
            ],
            "isDialog": nil,
        ]
        // NOTE: the popup webview has no Flutter channel yet (it is created
        // with init(frame:configuration:) and only gets a channel when a
        // platform view binds it). Fire the event on the opener webview's
        // channel so Dart receives it and can render the popup.
        self.channel?.invokeMethod("onCreateWindow", arguments: createWindowAction)

        return popupWebView
    }

    public func webViewDidClose(_ webView: WKWebView) {
        // Called when the page closes its popup (window.close()). Without this,
        // an unhandled popup's off-screen NSWindow + webview form a retain
        // cycle (window.contentView <-> popupWindow) that would leak.
        guard let windowId = windowId else { return }
        InAppWebView.windowWebViews.removeValue(forKey: windowId)
        popupWindow?.close()
        popupWindow = nil

        // If the channel is bound, invoke immediately; otherwise route through
        // the opener's channel or queue the event for replay after bindChannels.
        if let channel = channel {
            channel.invokeMethod("onCloseWindow", arguments: nil)
        } else if let opener = opener, let openerChannel = opener.channel {
            // Route the event through the opener's channel with the windowId
            // so Dart can associate it with the correct popup webview.
            openerChannel.invokeMethod(
                "onCloseWindow", arguments: ["windowId": windowId])
        } else {
            // Queue the event for replay when bindChannels is called
            InAppWebView.pendingCloseEvents.insert(windowId)
        }
    }

    public func webView(
        _ webView: WKWebView, runJavaScriptAlertPanelWithMessage message: String,
        initiatedByFrame frame: WKFrameInfo, completionHandler: @escaping () -> Void
    ) {
        // pauseTimers hack: an alert() is used to block the JS thread. If
        // pauseTimers is active, swallow the alert and stash the completion
        // handler so resumeTimers can invoke it.
        if isPausedTimers {
            isPausedTimersCompletionHandler = completionHandler
            return
        }
        var arguments: [String: Any] = [:]
        arguments["message"] = message
        arguments["url"] = frame.request.url?.absoluteString ?? ""
        arguments["isMainFrame"] = frame.isMainFrame
        arguments["iosIsMainFrame"] = frame.isMainFrame

        channel.invokeMethod("onJsAlert", arguments: arguments) { result in
            if let result = result as? [String: Any] {
                let handledByClient = result["handledByClient"] as? Bool ?? false
                if !handledByClient {
                    let alert = NSAlert()
                    alert.messageText = message
                    alert.addButton(withTitle: "OK")
                    alert.runModal()
                }
            } else {
                let alert = NSAlert()
                alert.messageText = message
                alert.addButton(withTitle: "OK")
                alert.runModal()
            }
            completionHandler()
        }
    }

    public func webView(
        _ webView: WKWebView, runJavaScriptConfirmPanelWithMessage message: String,
        initiatedByFrame frame: WKFrameInfo, completionHandler: @escaping (Bool) -> Void
    ) {
        var arguments: [String: Any] = [:]
        arguments["message"] = message
        arguments["url"] = frame.request.url?.absoluteString ?? ""
        arguments["isMainFrame"] = frame.isMainFrame
        arguments["iosIsMainFrame"] = frame.isMainFrame

        channel.invokeMethod("onJsConfirm", arguments: arguments) { result in
            if let result = result as? [String: Any] {
                let handledByClient = result["handledByClient"] as? Bool ?? false
                if !handledByClient {
                    let alert = NSAlert()
                    alert.messageText = message
                    alert.addButton(withTitle: "OK")
                    alert.addButton(withTitle: "Cancel")
                    let res = alert.runModal()
                    completionHandler(res == .alertFirstButtonReturn)
                } else {
                    let action = result["action"] as? Int
                    completionHandler(action == 0)
                }
            } else {
                let alert = NSAlert()
                alert.messageText = message
                alert.addButton(withTitle: "OK")
                alert.addButton(withTitle: "Cancel")
                let res = alert.runModal()
                completionHandler(res == .alertFirstButtonReturn)
            }
        }
    }

    public func webView(
        _ webView: WKWebView, runJavaScriptTextInputPanelWithPrompt prompt: String,
        defaultText: String?, initiatedByFrame frame: WKFrameInfo,
        completionHandler: @escaping (String?) -> Void
    ) {
        var arguments: [String: Any] = [:]
        arguments["message"] = prompt
        arguments["defaultValue"] = defaultText
        arguments["url"] = frame.request.url?.absoluteString ?? ""
        arguments["isMainFrame"] = frame.isMainFrame
        arguments["iosIsMainFrame"] = frame.isMainFrame

        channel.invokeMethod("onJsPrompt", arguments: arguments) { result in
            if let result = result as? [String: Any] {
                let handledByClient = result["handledByClient"] as? Bool ?? false
                if !handledByClient {
                    let alert = NSAlert()
                    alert.messageText = prompt
                    alert.addButton(withTitle: "OK")
                    alert.addButton(withTitle: "Cancel")

                    let input = NSTextField(frame: NSRect(x: 0, y: 0, width: 200, height: 24))
                    input.stringValue = defaultText ?? ""
                    alert.accessoryView = input

                    let res = alert.runModal()
                    if res == .alertFirstButtonReturn {
                        completionHandler(input.stringValue)
                    } else {
                        completionHandler(nil)
                    }
                } else {
                    let action = result["action"] as? Int
                    let value = result["value"] as? String
                    if action == 0 {
                        completionHandler(value)
                    } else {
                        completionHandler(nil)
                    }
                }
            } else {
                let alert = NSAlert()
                alert.messageText = prompt
                alert.addButton(withTitle: "OK")
                alert.addButton(withTitle: "Cancel")

                let input = NSTextField(frame: NSRect(x: 0, y: 0, width: 200, height: 24))
                input.stringValue = defaultText ?? ""
                alert.accessoryView = input

                let res = alert.runModal()
                if res == .alertFirstButtonReturn {
                    completionHandler(input.stringValue)
                } else {
                    completionHandler(nil)
                }
            }
        }
    }

    // MARK: - Open panel / <input type="file"> chooser (WKUIDelegate)

    // WKWebView never opens a file picker by itself: for a page's
    // <input type="file"> activation it asks its UI delegate for one via
    // webView(_:runOpenPanelWith:...). Without the method WebKit drops the
    // activation — the completion handler is never called, no panel ever
    // appears, and file uploads are impossible in every embedding app
    // (issue #408).
    //
    // The panel presentation sits behind the `openPanelPresenter` seam so
    // CI (and hosts that want their own picker, e.g. a Puppeteer-parity
    // waitForFileChooser) can substitute a fixed-URL picker; the real
    // NSOpenPanel is the default when no presenter is registered.
    // WKOpenPanelParameters does not carry the input's `accept` types, so
    // no type filter is applied — matching WebKit's own contract.
    //
    // NSOpenPanel-granted access is exactly the user-selected read path
    // (`com.apple.security.files.user-selected.read-write`), so no
    // entitlement change is needed in consuming apps.

    /// Injectable picker seam (issue #408): substitutes the NSOpenPanel
    /// presentation. Receives the WebKit parameters and MUST call the
    /// handler with the picked URLs, or nil on cancel.
    ///
    /// WebKit invokes the delegate on the MAIN thread; a custom presenter
    /// must likewise call the handler on the main thread.
    public var openPanelPresenter: ((WKOpenPanelParameters, @escaping ([URL]?) -> Void) -> Void)?

    public func webView(
        _ webView: WKWebView, runOpenPanelWith parameters: WKOpenPanelParameters,
        initiatedByFrame frame: WKFrameInfo,
        completionHandler: @escaping ([URL]?) -> Void
    ) {
        // A headless (off-screen) webview has no user to pick files: fail
        // fast with the cancel completion instead of surfacing an app-modal
        // panel that automation can never answer — runModal() would hang the
        // headless app forever (issue #633 consumer contract).
        if isHeadlessOffscreen {
            completionHandler(nil)
            return
        }
        if let presenter = openPanelPresenter {
            presenter(parameters, completionHandler)
            return
        }

        let panel = NSOpenPanel()
        panel.canChooseFiles = true
        // A `webkitdirectory` input asks the panel for folders: WebKit maps
        // the input attribute to allowsDirectories, and the panel must honor
        // it or folder upload is dead (issue #633 consumer contract; the
        // merged #418 hard-coded false, dropping the mapping the pin had).
        panel.canChooseDirectories = parameters.allowsDirectories
        panel.allowsMultipleSelection = parameters.allowsMultipleSelection
        panel.resolvesAliases = true

        let finish: (NSApplication.ModalResponse) -> Void = { response in
            if response == .OK, !panel.urls.isEmpty {
                let urls = panel.urls
                completionHandler(urls)
            } else {
                completionHandler(nil)
            }
        }

        if let window = self.window {
            // Sheet-modal relative to the webview's window, as a native
            // app presents its file pickers.
            panel.beginSheetModal(for: window, completionHandler: finish)
        } else {
            // Windowless (headless) embedding: fall back to app-modal.
            finish(panel.runModal())
        }
    }

    // MARK: - Media capture / device orientation permission (macOS 12+)
    //
    // Ports the iOS WKUIDelegate implementation
    // (zikzak_inappwebview_ios/.../InAppWebView/InAppWebView.swift:2044+) to
    // macOS. Without these, any page calling getUserMedia() (camera/microphone)
    // is silently denied on macOS because WKWebView defaults to
    // WKPermissionDecision.deny when the delegate does not implement
    // requestMediaCapturePermissionForOrigin. See issue #195.
    //
    // The delegate dispatches onPermissionRequest to Dart (the same event the
    // iOS port and the shared Dart platform interface already use) and maps the
    // returned PermissionResponse.action back to WKPermissionDecision:
    //   0 -> .deny, 1 -> .grant, 2 -> .prompt  (see PermissionResponseAction).
    // If Dart returns no action (or the channel has no handler), we default to
    // .deny - matching the iOS callback.defaultBehaviour - so we never leave
    // the async decisionHandler uncalled (which would otherwise hang WebKit).
    //
    // SAFETY: We guard on `isDisposed` before invoking the FlutterMethodChannel
    // to prevent crashes if the InAppWebView is torn down while a permission
    // request is in flight. If disposed, we immediately deny — this matches the
    // iOS channelDelegate-nil fallback and is always safe.

    /// Resolves a PermissionResponse into a WKPermissionDecision, guarding
    /// against double-invocation of the decisionHandler (which WebKit forbids).
    @available(macOS 12.0, *)
    private static func resolvePermissionDecision(
        response: PermissionResponse?,
        decisionHandler: @escaping (WKPermissionDecision) -> Void,
        decisionHandlerCalled: inout Bool
    ) {
        guard !decisionHandlerCalled else { return }
        decisionHandlerCalled = true
        if let action = response?.action {
            switch action {
            case 1:  // PermissionResponseAction.GRANT
                decisionHandler(.grant)
            case 2:  // PermissionResponseAction.PROMPT
                decisionHandler(.prompt)
            default:  // 0 == PermissionResponseAction.DENY
                decisionHandler(.deny)
            }
        } else {
            decisionHandler(.deny)
        }
    }

    // MARK: - Context Menu (WKUIDelegate)

    @available(macOS 12.0, *)
    public func webView(
        _ webView: WKWebView,
        requestMediaCapturePermissionFor origin: WKSecurityOrigin,
        initiatedByFrame frame: WKFrameInfo,
        type: WKMediaCaptureType,
        decisionHandler: @escaping (WKPermissionDecision) -> Void
    ) {
        // If the WebView is already disposed, deny immediately to avoid
        // invoking a torn-down FlutterMethodChannel.
        guard !isDisposed else {
            decisionHandler(.deny)
            return
        }

        let originString =
            "\(origin.protocol)://\(origin.host)"
            + (origin.port != 0 ? ":" + String(origin.port) : "")
        let permissionRequest = PermissionRequest(
            origin: originString, resources: [type.rawValue], frame: frame)

        var decisionHandlerCalled = false
        channel.invokeMethod(
            "onPermissionRequest",
            arguments: permissionRequest.toMap()
        ) { result in
            if let map = result as? [String: Any] {
                InAppWebView.resolvePermissionDecision(
                    response: PermissionResponse.fromMap(map: map),
                    decisionHandler: decisionHandler,
                    decisionHandlerCalled: &decisionHandlerCalled)
            } else {
                // Log non-dictionary results (FlutterError / not-implemented)
                // for debuggability, then deny — matching iOS callback.error.
                if let error = result as? FlutterError {
                    print("[InAppWebView] onPermissionRequest error: \(error.code) – \(error.message ?? "")")
                }
                InAppWebView.resolvePermissionDecision(
                    response: nil,
                    decisionHandler: decisionHandler,
                    decisionHandlerCalled: &decisionHandlerCalled)
            }
        }
    }



    // MARK: - Default-menu suppression (WKWebView default NSMenu)

    /// Called by AppKit when a contextual menu is about to be displayed.
    ///
    /// When the WKUIDelegate returns `nil` from
    /// `webView(_:contextMenuForElement:willDisplayWithHighlight:)`, WebKit
    /// falls back to its default NSMenu (per Apple's documentation). To
    /// honor `hideDefaultSystemContextMenuItems == true` with no custom items,
    /// we set `suppressDefaultMenuNext` in the delegate and cancel tracking
    /// here before the default menu becomes visible.
    ///
    /// This override is the supported macOS menu-override path (per
    /// CodeRabbit's review of commit 62971480). It only fires when the
    /// delegate returned `nil`; when the delegate returned our custom
    /// `NSMenu`, the flag is false and we simply forward to `super`.
    public override func willOpenMenu(_ menu: NSMenu, with event: NSEvent) {
        super.willOpenMenu(menu, with: event)
        if suppressDefaultMenuNext {
            suppressDefaultMenuNext = false
            // Cancel tracking on the default menu so it is not displayed.
            // Dispatching async ensures the menu has entered its tracking
            // loop before we cancel (cancelTracking on a menu that has not
            // yet started tracking is a no-op).
            DispatchQueue.main.async { [weak menu] in
                menu?.cancelTracking()
            }
        }
    }



    // MARK: - NSMenuDelegate

    public func menuDidClose(_ menu: NSMenu) {
        onHideContextMenu()
    }

    // MARK: - Context Menu channel events

    func onCreateContextMenu(hitTestResult: HitTestResult) {
        contextMenuIsShowing = true
        channel?.invokeMethod("onCreateContextMenu", arguments: hitTestResult.toMap())
    }

    func onHideContextMenu() {
        if !contextMenuIsShowing {
            return
        }
        contextMenuIsShowing = false
        contextMenuItemTargets = []
        let arguments: [String: Any?] = [:]
        channel?.invokeMethod("onHideContextMenu", arguments: arguments)
    }

    func onContextMenuActionItemClicked(id: Any, title: String) {
        let arguments: [String: Any?] = [
            "id": id,
            "title": title,
        ]
        channel?.invokeMethod("onContextMenuActionItemClicked", arguments: arguments)
        // After a custom item is clicked, fire onHideContextMenu to match iOS.
        onHideContextMenu()
    }
}
