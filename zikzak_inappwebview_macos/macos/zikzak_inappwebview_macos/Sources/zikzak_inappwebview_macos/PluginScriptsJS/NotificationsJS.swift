//
//  NotificationsJS.swift
//  zikzak_inappwebview
//
//  Issue #478 — Web Notifications JS shim (macOS).
//
//  Overrides the page's `Notification` constructor and
//  `Notification.requestPermission` so a web page's notification calls are
//  forwarded over the plugin's JS-handler channel to the native
//  `NotificationBridge`, which delivers through `UNUserNotificationCenter`.
//  The native tap callback arrives separately as `onNotificationTap`.
//
//  This mirrors the PasskeysJS shim (issue #358): the page keeps the standard
//  Web Notifications API surface; the bridge is an implementation detail.
//

import Foundation
import WebKit

let NOTIFICATIONS_JS_PLUGIN_SCRIPT_GROUP_NAME =
    "IN_APP_WEBVIEW_NOTIFICATIONS_JS_PLUGIN_SCRIPT"

/// Web Notifications JS shim. Generated-style source kept in Swift so it is
/// injected with the rest of the plugin user scripts at document start.
let NOTIFICATIONS_JS_SOURCE = """
(function() {
    if (window.__zikzakNotificationsShimInstalled) return;
    window.__zikzakNotificationsShimInstalled = true;

    function bridgeCall(payload) {
        return window.\(JAVASCRIPT_BRIDGE_NAME).callHandler('NotificationBridge', payload);
    }

    // Notification.permission / requestPermission are static on the page's
    // Notification constructor; both are forwarded to the native bridge so the
    // value reflects the macOS notification-centre authorization, not WebKit's
    // own (always-"granted"-in-page) notion.
    var NativeNotification = window.Notification;
    function WebNotification(title, options) {
        options = options || {};
        // Populate the standard instance surface so pages that read
        // `n.title` / `n.body` / `n.tag` / `n.data` or assign `n.onclick`
        // and call `n.close()` keep working.
        this.title = String(title == null ? '' : title);
        this.body = options.body != null ? String(options.body) : '';
        this.tag = options.tag != null ? String(options.tag) : undefined;
        this.data = options.data !== undefined ? options.data : null;
        this.onclick = null;
        this.onshow = null;
        this.onerror = null;
        this.close = function() {};
        // Taps are delivered to the HOST via onNotificationTap, not to the
        // page, so `onclick` is accepted but not fired from a native tap.
        bridgeCall({ method: 'show', title: this.title, options: options });
    }
    WebNotification.permission = 'default';
    WebNotification.requestPermission = function() {
        return bridgeCall({ method: 'requestPermission' }).then(function(res) {
            WebNotification.permission = (res && res.permission) ? res.permission : 'denied';
            return WebNotification.permission;
        });
    };
    if (NativeNotification) {
        // Preserve the static constants the spec exposes.
        ['permission', 'maxActions'].forEach(function(k) {
            if (NativeNotification[k] !== undefined && WebNotification[k] === undefined) {
                WebNotification[k] = NativeNotification[k];
            }
        });
    }
    Object.defineProperty(window, 'Notification', {
        value: WebNotification, writable: true, configurable: true
    });

    // Prime the permission value once so `Notification.permission` is correct
    // before a page calls requestPermission().
    try {
        WebNotification.requestPermission().then(function(p) {
            WebNotification.permission = p;
        });
    } catch (e) {}
})();
"""
