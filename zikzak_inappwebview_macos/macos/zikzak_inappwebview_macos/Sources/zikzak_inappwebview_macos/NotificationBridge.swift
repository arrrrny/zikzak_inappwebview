//
//  NotificationBridge.swift
//  zikzak_inappwebview
//
//  Issue #478 — Web Notifications permission, delivery, and tap bridge.
//
//  A web page calls `Notification.requestPermission()` and then
//  `new Notification(title, options)`. WebKit's WKWebView does not surface
//  those to the macOS notification centre on its own, so the injected
//  NotificationsJS shim overrides the page's `Notification` constructor and
//  `requestPermission`, forwards each call over the plugin's JS-handler
//  channel, and this bridge delivers the notification through
//  `UNUserNotificationCenter`. On the first `requestPermission` the bridge
//  also requests OS authorization (`requestAuthorization`), so the page's
//  permission reflects — and can trigger — the real macOS prompt.
//
//  Wire protocol (every call resolves with a JSON dictionary):
//    {"method": "requestPermission"}            -> {"permission": "granted"|"denied"|"default"}
//    {"method": "show", "title": ..., "options": {...}}
//                                               -> {"ok": true}
//
//  Taps: the bridge is the `UNUserNotificationCenterDelegate`. When the user
//  taps a delivered notification it invokes `onNotificationTap` on the webview
//  channel with the originating origin, the web tag, the page `data` payload
//  and the clicked action id — everything the host needs to route the tap back
//  to the originating tab (consumed by zuraffa_browser#1228).
//

import Cocoa
import Foundation
import UserNotifications
import WebKit

public class NotificationBridge: NSObject {

    private weak var webView: InAppWebView?
    private let center: UNUserNotificationCenter
    let origin: String

    /// The host channel method the tap callback is delivered on. Kept as a
    /// constant so the Dart side and the source-contract tests agree on one
    /// name.
    static let tapCallbackMethod = "onNotificationTap"

    public init(webView: InAppWebView, origin: String) {
        self.webView = webView
        self.origin = origin
        self.center = UNUserNotificationCenter.current()
        super.init()
        // `UNUserNotificationCenter.current()` is an app-wide singleton, so a
        // per-origin bridge must NOT each own the delegate — only the last one
        // set would be live. Register with the shared dispatcher, which routes
        // each tap back to the bridge whose origin matches the notification's
        // `userInfo` (see NotificationTapDispatcher).
        NotificationTapDispatcher.shared.register(self)
        self.center.delegate = NotificationTapDispatcher.shared
    }

    deinit {
        NotificationTapDispatcher.shared.unregister(self)
    }

    // MARK: - Entry point

    /// `argsJson` is the JS bridge's `args` field: a JSON array whose first
    /// element is the shim's `{method, ...}` payload object.
    func handleCall(
        argsJson: String,
        completion: @escaping ([String: Any]) -> Void
    ) {
        let data =
            argsJson.data(using: .utf8)
            ?? Data("[]".utf8)
        let array =
            (try? JSONSerialization.jsonObject(with: data)) as? [Any] ?? []
        let payload =
            array.first as? [String: Any] ?? [:]
        let method = payload["method"] as? String ?? ""

        switch method {
        case "requestPermission":
            handleRequestPermission(completion: completion)
        case "show":
            handleShow(payload: payload, completion: completion)
        default:
            completion(["ok": false, "error": "unknown method: \(method)"])
        }
    }

    // MARK: - requestPermission

    private func handleRequestPermission(
        completion: @escaping ([String: Any]) -> Void
    ) {
        center.getNotificationSettings { settings in
            switch settings.authorizationStatus {
            case .notDetermined:
                // First use: actually trigger the OS authorization prompt, then
                // report the resulting status. Without this the page's
                // `Notification.requestPermission()` would resolve to "default"
                // forever and `center.add(...)` would never deliver.
                self.center.requestAuthorization(
                    options: [.alert, .sound, .badge]
                ) { granted, error in
                    let status: UNAuthorizationStatus
                    if error != nil {
                        status = .denied
                    } else {
                        status = granted ? .authorized : .denied
                    }
                    completion([
                        "permission": NotificationBridge.webPermission(
                            for: status)
                    ])
                }
            default:
                completion([
                    "permission": NotificationBridge.webPermission(
                        for: settings.authorizationStatus)
                ])
            }
        }
    }

    /// Maps a `UNAuthorizationStatus` to the web `Notification.permission`
    /// string. `authorized`/`provisional`/`ephemeral` all read as "granted" to
    /// a web page; `denied` is "denied"; `notDetermined` is "default" so the
    /// shim can trigger the native prompt.
    static func webPermission(for status: UNAuthorizationStatus) -> String {
        switch status {
        case .authorized, .provisional, .ephemeral:
            return "granted"
        case .denied:
            return "denied"
        case .notDetermined:
            return "default"
        @unknown default:
            return "default"
        }
    }

    // MARK: - show (delivery)

    private func handleShow(
        payload: [String: Any],
        completion: @escaping ([String: Any]) -> Void
    ) {
        let title = payload["title"] as? String ?? ""
        let options = payload["options"] as? [String: Any] ?? [:]

        let content = UNMutableNotificationContent()
        content.title = title
        if let body = options["body"] as? String {
            content.body = body
        }
        // The page `data` payload rides on userInfo so the tap callback can
        // hand it back to the host verbatim.
        var userInfo: [String: Any] = [NotificationBridge.originKey: origin]
        if let data = options["data"] as? [String: Any] {
            userInfo[NotificationBridge.dataKey] = data
        }
        content.userInfo = userInfo
        if let sound = options["silent"] as? Bool, sound {
            content.sound = nil
        } else {
            content.sound = .default
        }

        // The web tag becomes the request identifier so a re-notification with
        // the same tag replaces the previous one (Notification semantics).
        let tag = options["tag"] as? String ?? UUID().uuidString
        let request = UNNotificationRequest(
            identifier: tag, content: content, trigger: nil)

        center.add(request) { error in
            if let error = error {
                completion(["ok": false, "error": error.localizedDescription])
            } else {
                completion(["ok": true])
            }
        }
    }

    // MARK: - userInfo keys (shared with the tap callback)

    static let originKey = "_zikzakOrigin"
    static let dataKey = "_zikzakData"

    // MARK: - UNUserNotificationCenterDelegate (tap routing)

    func forwardTap(response: UNNotificationResponse) {
        let userInfo = response.notification.request.content.userInfo
        let tapOrigin =
            userInfo[NotificationBridge.originKey] as? String ?? origin
        let data = userInfo[NotificationBridge.dataKey]
        let actionId = response.actionIdentifier

        let arguments: [String: Any?] = [
            "origin": tapOrigin,
            "tag": response.notification.request.identifier,
            "data": data,
            // `UNNotificationDefaultActionIdentifier` is the body tap; surface
            // it as an empty action id to match the web Notification click.
            "actionId":
                actionId == UNNotificationDefaultActionIdentifier
                ? "" : actionId,
        ]
        webView?.channel?.invokeMethod(
            NotificationBridge.tapCallbackMethod, arguments: arguments)
    }
}

/// A single shared `UNUserNotificationCenterDelegate`.
///
/// `UNUserNotificationCenter.current()` is an app-wide singleton with ONE
/// delegate slot, so per-origin `NotificationBridge` instances cannot each own
/// it — only the last one set would be live. This dispatcher holds every live
/// bridge and routes each tap to the bridge whose `origin` matches the
/// notification's `userInfo` origin, so foreground presentation (`willPresent`)
/// and tap forwarding stay correct no matter how many origins are in play.
public final class NotificationTapDispatcher: NSObject,
    UNUserNotificationCenterDelegate {

    public static let shared = NotificationTapDispatcher()

    private var bridges: [NotificationBridge] = []
    private let lock = NSLock()

    private override init() {
        super.init()
    }

    func register(_ bridge: NotificationBridge) {
        lock.lock()
        defer { lock.unlock() }
        if !bridges.contains(where: { $0 === bridge }) {
            bridges.append(bridge)
        }
    }

    func unregister(_ bridge: NotificationBridge) {
        lock.lock()
        defer { lock.unlock() }
        bridges.removeAll { $0 === bridge }
    }

    private func bridge(
        for origin: String?
    ) -> NotificationBridge? {
        lock.lock()
        defer { lock.unlock() }
        if let origin = origin,
            let match = bridges.first(where: { $0.origin == origin })
        {
            return match
        }
        // Fallback: the most recently registered bridge.
        return bridges.last
    }

    public func userNotificationCenter(
        _ center: UNUserNotificationCenter,
        didReceive response: UNNotificationResponse,
        withCompletionHandler completionHandler: @escaping () -> Void
    ) {
        let userInfo = response.notification.request.content.userInfo
        let origin = userInfo[NotificationBridge.originKey] as? String
        bridge(for: origin)?.forwardTap(response: response)
        completionHandler()
    }

    public func userNotificationCenter(
        _ center: UNUserNotificationCenter,
        willPresent notification: UNNotification,
        withCompletionHandler completionHandler:
            @escaping (UNNotificationPresentationOptions) -> Void
    ) {
        // Show the notification even when the app is in the foreground.
        if #available(macOS 11.0, *) {
            completionHandler([.banner, .sound])
        } else {
            completionHandler([.alert, .sound])
        }
    }
}
