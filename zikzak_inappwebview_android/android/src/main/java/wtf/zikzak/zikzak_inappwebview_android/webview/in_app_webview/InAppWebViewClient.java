package wtf.zikzak.zikzak_inappwebview_android.webview.in_app_webview;

import android.annotation.SuppressLint;
import android.annotation.TargetApi;
import android.graphics.Bitmap;
import android.net.Uri;
import android.net.http.SslError;
import android.os.Build;
import android.os.Message;
import android.util.Log;
import android.view.KeyEvent;
import android.webkit.ClientCertRequest;
import android.webkit.CookieManager;
import android.webkit.HttpAuthHandler;
import android.webkit.RenderProcessGoneDetail;
import android.webkit.SafeBrowsingResponse;
import android.webkit.SslErrorHandler;
import android.webkit.ValueCallback;
import android.webkit.WebResourceError;
import android.webkit.WebResourceRequest;
import android.webkit.WebResourceResponse;
import android.webkit.WebView;
import android.webkit.WebViewClient;
import androidx.annotation.NonNull;
import androidx.annotation.Nullable;
import androidx.annotation.RequiresApi;
import androidx.webkit.WebResourceRequestCompat;
import androidx.webkit.WebViewFeature;
import java.io.ByteArrayInputStream;
import java.net.URI;
import java.net.URISyntaxException;
import java.util.List;
import java.util.Map;
import java.util.regex.Matcher;
import java.util.regex.Pattern;
import wtf.zikzak.zikzak_inappwebview_android.Util;
import wtf.zikzak.zikzak_inappwebview_android.credential_database.CredentialDatabase;
import wtf.zikzak.zikzak_inappwebview_android.in_app_browser.InAppBrowserDelegate;
import wtf.zikzak.zikzak_inappwebview_android.plugin_scripts_js.JavaScriptBridgeJS;
import wtf.zikzak.zikzak_inappwebview_android.security.CertificatePinningManager;
import wtf.zikzak.zikzak_inappwebview_android.security.HTTPSOnlyManager;
import wtf.zikzak.zikzak_inappwebview_android.security.URLValidationManager;
import wtf.zikzak.zikzak_inappwebview_android.types.ClientCertChallenge;
import wtf.zikzak.zikzak_inappwebview_android.types.ClientCertResponse;
import wtf.zikzak.zikzak_inappwebview_android.types.CustomSchemeResponse;
import wtf.zikzak.zikzak_inappwebview_android.types.HttpAuthResponse;
import wtf.zikzak.zikzak_inappwebview_android.types.HttpAuthenticationChallenge;
import wtf.zikzak.zikzak_inappwebview_android.types.NavigationAction;
import wtf.zikzak.zikzak_inappwebview_android.types.NavigationActionPolicy;
import wtf.zikzak.zikzak_inappwebview_android.types.ServerTrustAuthResponse;
import wtf.zikzak.zikzak_inappwebview_android.types.ServerTrustChallenge;
import wtf.zikzak.zikzak_inappwebview_android.security.ZikZakSecurityManager;
import wtf.zikzak.zikzak_inappwebview_android.types.URLCredential;
import wtf.zikzak.zikzak_inappwebview_android.types.URLProtectionSpace;
import wtf.zikzak.zikzak_inappwebview_android.types.URLRequest;
import wtf.zikzak.zikzak_inappwebview_android.types.WebResourceErrorExt;
import wtf.zikzak.zikzak_inappwebview_android.types.WebResourceRequestExt;
import wtf.zikzak.zikzak_inappwebview_android.types.WebResourceResponseExt;
import wtf.zikzak.zikzak_inappwebview_android.webview.WebViewChannelDelegate;
import java.util.HashMap;

public class InAppWebViewClient extends WebViewClient {

    protected static final String LOG_TAG = "IAWebViewClient";
    private InAppBrowserDelegate inAppBrowserDelegate;
    private static int previousAuthRequestFailureCount = 0;
    private static List<URLCredential> credentialsProposed = null;
    private final CertificatePinningManager certificatePinningManager;
    private final HTTPSOnlyManager httpsOnlyManager;
    private final URLValidationManager urlValidator;

    public InAppWebViewClient(InAppBrowserDelegate inAppBrowserDelegate) {
        super();
        this.inAppBrowserDelegate = inAppBrowserDelegate;
        this.certificatePinningManager = new CertificatePinningManager();
        this.httpsOnlyManager = new HTTPSOnlyManager();
        this.urlValidator = new URLValidationManager();
    }

    /**
     * Get the certificate pinning manager for configuration
     * @return CertificatePinningManager instance
     */
    public CertificatePinningManager getCertificatePinningManager() {
        return certificatePinningManager;
    }

    /**
     * Get the HTTPS-only manager for configuration
     * @return HTTPSOnlyManager instance
     */
    public HTTPSOnlyManager getHTTPSOnlyManager() {
        return httpsOnlyManager;
    }

    /**
     * Get the URL validation manager for configuration
     * @return URLValidationManager instance
     */
    public URLValidationManager getURLValidationManager() {
        return urlValidator;
    }

    /**
     * Add security headers to a WebResourceResponse
     * This implements proper HTTP header-based CSP (not JavaScript injection)
     *
     * @param response Original WebResourceResponse (can be null)
     * @param url URL being loaded
     * @param webView The WebView instance
     * @return Modified response with security headers, or null if input was null
     */
    @RequiresApi(api = Build.VERSION_CODES.LOLLIPOP)
    private WebResourceResponse addSecurityHeaders(
        WebResourceResponse response,
        String url,
        InAppWebView webView
    ) {
        if (response == null) {
            return null;
        }

        try {
            // Get security manager instance
            ZikZakSecurityManager securityManager =
                ZikZakSecurityManager.getInstance(webView.getContext());

            // Get existing headers or create new map
            Map<String, String> headers = response.getResponseHeaders();
            if (headers == null) {
                headers = new HashMap<>();
            }

            // Add security headers via the security manager
            headers = securityManager.addSecurityHeadersToResponse(headers, url);

            // Create new response with updated headers
            return new WebResourceResponse(
                response.getMimeType(),
                response.getEncoding(),
                response.getStatusCode(),
                response.getReasonPhrase(),
                headers,
                response.getData()
            );
        } catch (Exception e) {
            Log.e(LOG_TAG, "Error adding security headers: " + e.getMessage(), e);
            return response; // Return original response if error occurs
        }
    }

    @TargetApi(Build.VERSION_CODES.LOLLIPOP)
    @Override
    public boolean shouldOverrideUrlLoading(
        WebView view,
        WebResourceRequest request
    ) {
        InAppWebView webView = (InAppWebView) view;

        // Validate URL for security (prevent javascript: scheme attacks)
        String url = request.getUrl().toString();
        if (urlValidator.isCustomScheme(url)) {
            if (webView.customSettings.useShouldOverrideUrlLoading) {
                onShouldOverrideUrlLoading(
                    webView,
                    url,
                    request.getMethod(),
                    request.getRequestHeaders(),
                    request.isForMainFrame(),
                    request.hasGesture(),
                    false
                );
            } else if (request.isForMainFrame()) {
                reportUnhandledCustomScheme(webView, url);
            }
            return true;
        }

        URLValidationManager.ValidationResult validationResult = urlValidator.validateURL(url);
        if (!validationResult.allowed) {
            Log.w(LOG_TAG, "Blocked navigation to unsafe URL: " + url +
                  " - Reason: " + validationResult.reason);
            return true; // Block navigation
        }

        // HTTPS-only enforcement
        HTTPSOnlyManager.ValidationResult httpsResult = httpsOnlyManager.validateURL(url);
        if (!httpsResult.isAllowed()) {
            Log.w(LOG_TAG, "Blocked insecure HTTP navigation: " + url +
                  " - Reason: " + httpsResult.getReason());
            return true; // Block navigation
        }
        if (httpsResult.getUpgradedURL() != null) {
            // URL was upgraded to HTTPS, load the upgraded version
            Log.d(LOG_TAG, "Upgrading HTTP to HTTPS: " + url + " -> " + httpsResult.getUpgradedURL());
            webView.loadUrl(httpsResult.getUpgradedURL());
            return true; // Override to load upgraded URL
        }

        if (webView.customSettings.useShouldOverrideUrlLoading) {
            if (
                webView.customSettings.regexToCancelOverrideUrlLoading != null
            ) {
                Pattern pattern = Pattern.compile(
                    webView.customSettings.regexToCancelOverrideUrlLoading
                );
                Matcher m = pattern.matcher(request.getUrl().toString());
                Log.i(
                    LOG_TAG,
                    request.getUrl().toString() + " isMatch " + m.matches()
                );
                if (m.matches() == false) return false;
            }
            boolean isRedirect = false;
            if (
                WebViewFeature.isFeatureSupported(
                    WebViewFeature.WEB_RESOURCE_REQUEST_IS_REDIRECT
                )
            ) {
                isRedirect = WebResourceRequestCompat.isRedirect(request);
            } else if (Build.VERSION.SDK_INT >= Build.VERSION_CODES.N) {
                isRedirect = request.isRedirect();
            }
            onShouldOverrideUrlLoading(
                webView,
                request.getUrl().toString(),
                request.getMethod(),
                request.getRequestHeaders(),
                request.isForMainFrame(),
                request.hasGesture(),
                isRedirect
            );
            if (webView.regexToCancelSubFramesLoadingCompiled != null) {
                if (request.isForMainFrame()) return true;
                else {
                    Matcher m =
                        webView.regexToCancelSubFramesLoadingCompiled.matcher(
                            request.getUrl().toString()
                        );
                    return m.matches();
                }
            } else {
                // There isn't any way to load an URL for a frame that is not the main frame,
                // so if the request is not for the main frame, the navigation is allowed.
                return request.isForMainFrame();
            }
        }
        return false;
    }

    @Override
    public boolean shouldOverrideUrlLoading(WebView webView, String url) {
        InAppWebView inAppWebView = (InAppWebView) webView;

        if (urlValidator.isCustomScheme(url)) {
            if (inAppWebView.customSettings.useShouldOverrideUrlLoading) {
                onShouldOverrideUrlLoading(
                    inAppWebView,
                    url,
                    "GET",
                    null,
                    true,
                    false,
                    false
                );
            } else {
                reportUnhandledCustomScheme(inAppWebView, url);
            }
            return true;
        }

        // Validate URL for security (prevent javascript: scheme attacks)
        URLValidationManager.ValidationResult validationResult = urlValidator.validateURL(url);
        if (!validationResult.allowed) {
            Log.w(LOG_TAG, "Blocked navigation to unsafe URL: " + url +
                  " - Reason: " + validationResult.reason);
            return true; // Block navigation
        }

        // HTTPS-only enforcement
        HTTPSOnlyManager.ValidationResult httpsResult = httpsOnlyManager.validateURL(url);
        if (!httpsResult.isAllowed()) {
            Log.w(LOG_TAG, "Blocked insecure HTTP navigation: " + url +
                  " - Reason: " + httpsResult.getReason());
            return true; // Block navigation
        }
        if (httpsResult.getUpgradedURL() != null) {
            // URL was upgraded to HTTPS, load the upgraded version
            Log.d(LOG_TAG, "Upgrading HTTP to HTTPS: " + url + " -> " + httpsResult.getUpgradedURL());
            inAppWebView.loadUrl(httpsResult.getUpgradedURL());
            return true; // Override to load upgraded URL
        }

        if (inAppWebView.customSettings.useShouldOverrideUrlLoading) {
            if (
                inAppWebView.customSettings.regexToCancelOverrideUrlLoading !=
                null
            ) {
                Pattern pattern = Pattern.compile(
                    inAppWebView.customSettings.regexToCancelOverrideUrlLoading
                );
                Matcher m = pattern.matcher(url);
                Log.i(LOG_TAG, url + " isMatch " + m.matches());
                if (m.matches() == false) return false;
            }
            onShouldOverrideUrlLoading(
                inAppWebView,
                url,
                "GET",
                null,
                true,
                false,
                false
            );
            return true;
        }
        return false;
    }

    /**
     * Tells the host app about a blocked app-specific scheme navigation, with
     * the same events as a load the WebView cannot handle.
     */
    private void reportUnhandledCustomScheme(InAppWebView webView, String url) {
        if (webView.channelDelegate == null) {
            return;
        }

        webView.channelDelegate.onLoadStart(url);
        webView.channelDelegate.onReceivedError(
            new WebResourceRequestExt(url, null, false, false, true, "GET"),
            new WebResourceErrorExt(
                WebViewClient.ERROR_UNSUPPORTED_SCHEME,
                "net::ERR_UNKNOWN_URL_SCHEME"
            )
        );
    }

    private void allowShouldOverrideUrlLoading(
        WebView webView,
        String url,
        @Nullable Map<String, String> headers,
        boolean isForMainFrame
    ) {
        if (isForMainFrame) {
            // There isn't any way to load an URL for a frame that is not the main frame,
            // so call this only on main frame.
            if (
                Build.VERSION.SDK_INT >= Build.VERSION_CODES.LOLLIPOP
            ) webView.loadUrl(url, headers);
            else webView.loadUrl(url);
        }
    }

    public void onShouldOverrideUrlLoading(
        final InAppWebView webView,
        final String url,
        final String method,
        @Nullable final Map<String, String> headers,
        final boolean isForMainFrame,
        boolean hasGesture,
        boolean isRedirect
    ) {
        URLRequest request = new URLRequest(url, method, null, headers, null);
        NavigationAction navigationAction = new NavigationAction(
            request,
            isForMainFrame,
            hasGesture,
            isRedirect
        );

        final WebViewChannelDelegate.ShouldOverrideUrlLoadingCallback callback =
            new WebViewChannelDelegate.ShouldOverrideUrlLoadingCallback() {
                @Override
                public boolean nonNullSuccess(
                    @NonNull NavigationActionPolicy result
                ) {
                    switch (result) {
                        case ALLOW:
                            allowShouldOverrideUrlLoading(
                                webView,
                                url,
                                headers,
                                isForMainFrame
                            );
                            break;
                        case CANCEL:
                        default:
                            break;
                    }
                    return false;
                }

                @Override
                public void defaultBehaviour(
                    @Nullable NavigationActionPolicy result
                ) {
                    // No host policy: an app-specific scheme stays blocked
                    if (!urlValidator.isCustomScheme(url)) {
                        allowShouldOverrideUrlLoading(
                            webView,
                            url,
                            headers,
                            isForMainFrame
                        );
                    } else if (isForMainFrame) {
                        reportUnhandledCustomScheme(webView, url);
                    }
                }

                @Override
                public void error(
                    String errorCode,
                    @Nullable String errorMessage,
                    @Nullable Object errorDetails
                ) {
                    Log.e(
                        LOG_TAG,
                        errorCode +
                        ", " +
                        ((errorMessage != null) ? errorMessage : "")
                    );
                    defaultBehaviour(null);
                }
            };

        if (webView.channelDelegate != null) {
            webView.channelDelegate.shouldOverrideUrlLoading(
                navigationAction,
                callback
            );
        } else {
            callback.defaultBehaviour(null);
        }
    }

    @SuppressLint("RestrictedApi")
    public void loadCustomJavaScriptOnPageStarted(WebView view) {
        InAppWebView webView = (InAppWebView) view;

        if (
            !WebViewFeature.isFeatureSupported(
                WebViewFeature.DOCUMENT_START_SCRIPT
            )
        ) {
            String source =
                webView.userContentController.generateWrappedCodeForDocumentStart();
            if (Build.VERSION.SDK_INT >= Build.VERSION_CODES.KITKAT) {
                webView.evaluateJavascript(
                    source,
                    (ValueCallback<String>) null
                );
            } else {
                webView.loadUrl(
                    "javascript:" + source.replaceAll("[\r\n]+", "")
                );
            }
        }
    }

    public void loadCustomJavaScriptOnPageFinished(WebView view) {
        InAppWebView webView = (InAppWebView) view;

        String source =
            webView.userContentController.generateWrappedCodeForDocumentEnd();

        if (Build.VERSION.SDK_INT >= Build.VERSION_CODES.KITKAT) {
            webView.evaluateJavascript(source, (ValueCallback<String>) null);
        } else {
            webView.loadUrl("javascript:" + source.replaceAll("[\r\n]+", ""));
        }
    }

    @Override
    public void onPageStarted(WebView view, String url, Bitmap favicon) {
        final InAppWebView webView = (InAppWebView) view;
        webView.isLoading = true;
        webView.disposeWebMessageChannels();
        webView.userContentController.resetContentWorlds();
        loadCustomJavaScriptOnPageStarted(webView);

        super.onPageStarted(view, url, favicon);

        if (inAppBrowserDelegate != null) {
            inAppBrowserDelegate.didStartNavigation(url);
        }

        if (webView.channelDelegate != null) {
            webView.channelDelegate.onLoadStart(url);
        }
    }

    @SuppressWarnings("deprecation")
    public void onPageFinished(WebView view, String url) {
        final InAppWebView webView = (InAppWebView) view;
        webView.isLoading = false;
        loadCustomJavaScriptOnPageFinished(webView);
        previousAuthRequestFailureCount = 0;
        credentialsProposed = null;

        super.onPageFinished(view, url);

        if (inAppBrowserDelegate != null) {
            inAppBrowserDelegate.didFinishNavigation(url);
        }

        // WebView not storing cookies reliable to local device storage
        CookieManager.getInstance().flush();

        String js = JavaScriptBridgeJS.PLATFORM_READY_JS_SOURCE;

        if (Build.VERSION.SDK_INT >= Build.VERSION_CODES.KITKAT) {
            webView.evaluateJavascript(js, (ValueCallback<String>) null);
        } else {
            webView.loadUrl("javascript:" + js.replaceAll("[\r\n]+", ""));
        }

        if (webView.channelDelegate != null) {
            webView.channelDelegate.onLoadStop(url);
        }

        if (webView.firstNavigationCompleted != null) {
            webView.firstNavigationCompleted.run();
        }
    }

    @Override
    public void doUpdateVisitedHistory(
        WebView view,
        String url,
        boolean isReload
    ) {
        super.doUpdateVisitedHistory(view, url, isReload);

        // url argument sometimes doesn't contain the new changed URL, so we get it again from the webview.
        url = view.getUrl();

        if (inAppBrowserDelegate != null) {
            inAppBrowserDelegate.didUpdateVisitedHistory(url);
        }

        final InAppWebView webView = (InAppWebView) view;
        if (webView.channelDelegate != null) {
            webView.channelDelegate.onUpdateVisitedHistory(url, isReload);
        }
    }

    @RequiresApi(api = Build.VERSION_CODES.M)
    @Override
    public void onReceivedError(
        WebView view,
        @NonNull WebResourceRequest request,
        @NonNull WebResourceError error
    ) {
        final InAppWebView webView = (InAppWebView) view;

        if (request.isForMainFrame()) {
            if (webView.customSettings.disableDefaultErrorPage) {
                webView.stopLoading();
                webView.loadUrl("about:blank");
            }

            webView.isLoading = false;
            previousAuthRequestFailureCount = 0;
            credentialsProposed = null;

            if (inAppBrowserDelegate != null) {
                inAppBrowserDelegate.didFailNavigation(
                    request.getUrl().toString(),
                    error.getErrorCode(),
                    error.getDescription().toString()
                );
            }
        }

        if (webView.channelDelegate != null) {
            webView.channelDelegate.onReceivedError(
                WebResourceRequestExt.fromWebResourceRequest(request),
                WebResourceErrorExt.fromWebResourceError(error)
            );
        }

        if (request.isForMainFrame() && webView.firstNavigationCompleted != null) {
            webView.firstNavigationCompleted.run();
        }
    }

    @SuppressLint("RestrictedApi")
    @Override
    public void onReceivedError(
        WebView view,
        int errorCode,
        String description,
        String failingUrl
    ) {
        final InAppWebView webView = (InAppWebView) view;

        // SUPPRESS_ERROR_PAGE feature is not supported in current androidx.webkit version
        // Commenting out to prevent crash - handle error page suppression manually
        if (webView.customSettings.disableDefaultErrorPage) {
            webView.stopLoading();
            webView.loadUrl("about:blank");
        }

        webView.isLoading = false;
        previousAuthRequestFailureCount = 0;
        credentialsProposed = null;

        if (inAppBrowserDelegate != null) {
            inAppBrowserDelegate.didFailNavigation(
                failingUrl,
                errorCode,
                description
            );
        }

        WebResourceRequestExt request = new WebResourceRequestExt(
            failingUrl,
            null,
            false,
            false,
            true,
            "GET"
        );

        WebResourceErrorExt error = new WebResourceErrorExt(
            errorCode,
            description
        );

        if (webView.channelDelegate != null) {
            webView.channelDelegate.onReceivedError(request, error);
        }

        // Deprecated overload: always a main-frame error.
        if (webView.firstNavigationCompleted != null) {
            webView.firstNavigationCompleted.run();
        }

        super.onReceivedError(view, errorCode, description, failingUrl);
    }

    @RequiresApi(api = Build.VERSION_CODES.M)
    @Override
    public void onReceivedHttpError(
        WebView view,
        WebResourceRequest request,
        WebResourceResponse errorResponse
    ) {
        super.onReceivedHttpError(view, request, errorResponse);

        final InAppWebView webView = (InAppWebView) view;
        if (webView.channelDelegate != null) {
            webView.channelDelegate.onReceivedHttpError(
                WebResourceRequestExt.fromWebResourceRequest(request),
                WebResourceResponseExt.fromWebResourceResponse(errorResponse)
            );
        }
    }

    @Override
    public void onReceivedHttpAuthRequest(
        final WebView view,
        final HttpAuthHandler handler,
        final String host,
        final String realm
    ) {
        final String url = view.getUrl();
        String protocol = "https";
        int port = 0;

        if (url != null) {
            try {
                URI uri = new URI(url);
                protocol = uri.getScheme();
                port = uri.getPort();
            } catch (URISyntaxException e) {
                Log.e(LOG_TAG, "", e);
            }
        }

        previousAuthRequestFailureCount++;

        if (credentialsProposed == null) credentialsProposed =
            CredentialDatabase.getInstance(
                view.getContext()
            ).getHttpAuthCredentials(host, protocol, realm, port);

        URLCredential credentialProposed = null;
        if (credentialsProposed != null && credentialsProposed.size() > 0) {
            credentialProposed = credentialsProposed.get(0);
        }

        URLProtectionSpace protectionSpace = new URLProtectionSpace(
            host,
            protocol,
            realm,
            port,
            view.getCertificate(),
            null
        );
        HttpAuthenticationChallenge challenge = new HttpAuthenticationChallenge(
            protectionSpace,
            previousAuthRequestFailureCount,
            credentialProposed
        );

        final InAppWebView webView = (InAppWebView) view;
        final String finalProtocol = protocol;
        final int finalPort = port;
        final WebViewChannelDelegate.ReceivedHttpAuthRequestCallback callback =
            new WebViewChannelDelegate.ReceivedHttpAuthRequestCallback() {
                @Override
                public boolean nonNullSuccess(
                    @NonNull HttpAuthResponse response
                ) {
                    Integer action = response.getAction();
                    if (action != null) {
                        switch (action) {
                            case 1:
                                String username = response.getUsername();
                                String password = response.getPassword();
                                boolean permanentPersistence =
                                    response.isPermanentPersistence();
                                if (permanentPersistence) {
                                    CredentialDatabase.getInstance(
                                        view.getContext()
                                    ).setHttpAuthCredential(
                                        host,
                                        finalProtocol,
                                        realm,
                                        finalPort,
                                        username,
                                        password
                                    );
                                }
                                handler.proceed(username, password);
                                break;
                            case 2:
                                if (credentialsProposed.size() > 0) {
                                    URLCredential credential =
                                        credentialsProposed.remove(0);
                                    handler.proceed(
                                        credential.getUsername(),
                                        credential.getPassword()
                                    );
                                } else {
                                    handler.cancel();
                                }
                                // used custom CredentialDatabase!
                                // handler.useHttpAuthUsernamePassword();
                                break;
                            case 0:
                            default:
                                credentialsProposed = null;
                                previousAuthRequestFailureCount = 0;
                                handler.cancel();
                        }

                        return false;
                    }

                    return true;
                }

                @Override
                public void defaultBehaviour(
                    @Nullable HttpAuthResponse result
                ) {
                    InAppWebViewClient.super.onReceivedHttpAuthRequest(
                        view,
                        handler,
                        host,
                        realm
                    );
                }

                @Override
                public void error(
                    String errorCode,
                    @Nullable String errorMessage,
                    @Nullable Object errorDetails
                ) {
                    Log.e(
                        LOG_TAG,
                        errorCode +
                        ", " +
                        ((errorMessage != null) ? errorMessage : "")
                    );
                    defaultBehaviour(null);
                }
            };

        if (webView.channelDelegate != null) {
            webView.channelDelegate.onReceivedHttpAuthRequest(
                challenge,
                callback
            );
        } else {
            callback.defaultBehaviour(null);
        }
    }

    @Override
    public void onReceivedSslError(
        final WebView view,
        final SslErrorHandler handler,
        final SslError sslError
    ) {
        final String url = sslError.getUrl();
        String host = "";
        String protocol = "https";
        int port = 0;

        try {
            URI uri = new URI(url);
            host = uri.getHost();
            protocol = uri.getScheme();
            port = uri.getPort();
        } catch (URISyntaxException e) {
            Log.e(LOG_TAG, "", e);
        }

        // Certificate pinning validation
        // Note: Android WebView doesn't expose the full certificate chain in onReceivedSslError
        // For production use, certificate pinning should be implemented at the network layer
        // This is a best-effort validation with available certificate info
        if (certificatePinningManager.isEnabled() && host != null && !host.isEmpty()) {
            Log.d(LOG_TAG, "Certificate pinning check for SSL error on: " + host);
            // In a real implementation, you'd need to extract the X509Certificate from SslCertificate
            // and validate it. This is a limitation of Android WebView's API.
            // For now, we log and proceed with standard SSL error handling.
            Log.w(LOG_TAG, "Certificate pinning in WebView has limitations. " +
                          "Consider using OkHttp with CertificatePinner for proper pinning.");
        }

        URLProtectionSpace protectionSpace = new URLProtectionSpace(
            host,
            protocol,
            null,
            port,
            sslError.getCertificate(),
            sslError
        );
        ServerTrustChallenge challenge = new ServerTrustChallenge(
            protectionSpace
        );

        final InAppWebView webView = (InAppWebView) view;
        final WebViewChannelDelegate.ReceivedServerTrustAuthRequestCallback callback =
            new WebViewChannelDelegate.ReceivedServerTrustAuthRequestCallback() {
                @Override
                public boolean nonNullSuccess(
                    @NonNull ServerTrustAuthResponse response
                ) {
                    Integer action = response.getAction();
                    if (action != null) {
                        switch (action) {
                            case 1:
                                handler.proceed();
                                break;
                            case 0:
                            default:
                                handler.cancel();
                        }

                        return false;
                    }

                    return true;
                }

                @Override
                public void defaultBehaviour(
                    @Nullable ServerTrustAuthResponse result
                ) {
                    InAppWebViewClient.super.onReceivedSslError(
                        view,
                        handler,
                        sslError
                    );
                }

                @Override
                public void error(
                    String errorCode,
                    @Nullable String errorMessage,
                    @Nullable Object errorDetails
                ) {
                    Log.e(
                        LOG_TAG,
                        errorCode +
                        ", " +
                        ((errorMessage != null) ? errorMessage : "")
                    );
                    defaultBehaviour(null);
                }
            };

        if (webView.channelDelegate != null) {
            webView.channelDelegate.onReceivedServerTrustAuthRequest(
                challenge,
                callback
            );
        } else {
            callback.defaultBehaviour(null);
        }
    }

    @RequiresApi(api = Build.VERSION_CODES.LOLLIPOP)
    @Override
    public void onReceivedClientCertRequest(
        final WebView view,
        final ClientCertRequest request
    ) {
        final String url = view.getUrl();
        final String host = request.getHost();
        String protocol = "https";
        final int port = request.getPort();

        if (url != null) {
            try {
                URI uri = new URI(url);
                protocol = uri.getScheme();
            } catch (URISyntaxException e) {
                Log.e(LOG_TAG, "", e);
            }
        }

        URLProtectionSpace protectionSpace = new URLProtectionSpace(
            host,
            protocol,
            null,
            port,
            view.getCertificate(),
            null
        );
        ClientCertChallenge challenge = new ClientCertChallenge(
            protectionSpace,
            request.getPrincipals(),
            request.getKeyTypes()
        );

        final InAppWebView webView = (InAppWebView) view;
        final WebViewChannelDelegate.ReceivedClientCertRequestCallback callback =
            new WebViewChannelDelegate.ReceivedClientCertRequestCallback() {
                @Override
                public boolean nonNullSuccess(
                    @NonNull ClientCertResponse response
                ) {
                    Integer action = response.getAction();
                    if (action != null && webView.plugin != null) {
                        switch (action) {
                            case 1:
                                {
                                    String certificatePath =
                                        (String) response.getCertificatePath();
                                    String certificatePassword =
                                        (String) response.getCertificatePassword();
                                    String keyStoreType =
                                        (String) response.getKeyStoreType();
                                    Util.PrivateKeyAndCertificates privateKeyAndCertificates =
                                        Util.loadPrivateKeyAndCertificate(
                                            webView.plugin,
                                            certificatePath,
                                            certificatePassword,
                                            keyStoreType
                                        );
                                    if (privateKeyAndCertificates != null) {
                                        request.proceed(
                                            privateKeyAndCertificates.privateKey,
                                            privateKeyAndCertificates.certificates
                                        );
                                    } else {
                                        request.cancel();
                                    }
                                }
                                break;
                            case 2:
                                request.ignore();
                                break;
                            case 0:
                            default:
                                request.cancel();
                        }

                        return false;
                    }

                    return true;
                }

                @Override
                public void defaultBehaviour(
                    @Nullable ClientCertResponse result
                ) {
                    InAppWebViewClient.super.onReceivedClientCertRequest(
                        view,
                        request
                    );
                }

                @Override
                public void error(
                    String errorCode,
                    @Nullable String errorMessage,
                    @Nullable Object errorDetails
                ) {
                    Log.e(
                        LOG_TAG,
                        errorCode +
                        ", " +
                        ((errorMessage != null) ? errorMessage : "")
                    );
                    defaultBehaviour(null);
                }
            };

        if (webView.channelDelegate != null) {
            webView.channelDelegate.onReceivedClientCertRequest(
                challenge,
                callback
            );
        } else {
            callback.defaultBehaviour(null);
        }
    }

    @Override
    public void onScaleChanged(WebView view, float oldScale, float newScale) {
        super.onScaleChanged(view, oldScale, newScale);
        final InAppWebView webView = (InAppWebView) view;
        webView.zoomScale =
            newScale / Util.getPixelDensity(webView.getContext());

        if (webView.channelDelegate != null) {
            webView.channelDelegate.onZoomScaleChanged(oldScale, newScale);
        }
    }

    @RequiresApi(api = Build.VERSION_CODES.O_MR1)
    @Override
    public void onSafeBrowsingHit(
        final WebView view,
        final WebResourceRequest request,
        final int threatType,
        final SafeBrowsingResponse callback
    ) {
        final InAppWebView webView = (InAppWebView) view;
        final WebViewChannelDelegate.SafeBrowsingHitCallback resultCallback =
            new WebViewChannelDelegate.SafeBrowsingHitCallback() {
                @Override
                public boolean nonNullSuccess(
                    @NonNull wtf.zikzak.zikzak_inappwebview_android.types.SafeBrowsingResponse response
                ) {
                    Integer action = response.getAction();
                    if (action != null) {
                        boolean report = response.isReport();
                        switch (action) {
                            case 0:
                                callback.backToSafety(report);
                                break;
                            case 1:
                                callback.proceed(report);
                                break;
                            case 2:
                            default:
                                callback.showInterstitial(report);
                        }

                        return false;
                    }

                    return true;
                }

                @Override
                public void defaultBehaviour(
                    @Nullable wtf.zikzak.zikzak_inappwebview_android.types.SafeBrowsingResponse result
                ) {
                    InAppWebViewClient.super.onSafeBrowsingHit(
                        view,
                        request,
                        threatType,
                        callback
                    );
                }

                @Override
                public void error(
                    String errorCode,
                    @Nullable String errorMessage,
                    @Nullable Object errorDetails
                ) {
                    Log.e(
                        LOG_TAG,
                        errorCode +
                        ", " +
                        ((errorMessage != null) ? errorMessage : "")
                    );
                    defaultBehaviour(null);
                }
            };

        if (webView.channelDelegate != null) {
            webView.channelDelegate.onSafeBrowsingHit(
                request.getUrl().toString(),
                threatType,
                resultCallback
            );
        } else {
            resultCallback.defaultBehaviour(null);
        }
    }

    public WebResourceResponse shouldInterceptRequest(
        WebView view,
        WebResourceRequestExt request
    ) {
        final InAppWebView webView = (InAppWebView) view;

        if (
            webView.webViewAssetLoaderExt != null &&
            webView.webViewAssetLoaderExt.loader != null
        ) {
            try {
                final Uri uri = Uri.parse(request.getUrl());
                WebResourceResponse webResourceResponse =
                    webView.webViewAssetLoaderExt.loader.shouldInterceptRequest(
                        uri
                    );
                if (webResourceResponse != null) {
                    // Add security headers to asset loader response
                    if (Build.VERSION.SDK_INT >= Build.VERSION_CODES.LOLLIPOP) {
                        return addSecurityHeaders(webResourceResponse, request.getUrl(), webView);
                    }
                    return webResourceResponse;
                }
            } catch (Exception e) {
                Log.e(LOG_TAG, "", e);
            }
        }

        if (webView.customSettings.useShouldInterceptRequest) {
            WebResourceResponseExt response = null;
            if (webView.channelDelegate != null) {
                try {
                    response = webView.channelDelegate.shouldInterceptRequest(
                        request
                    );
                } catch (InterruptedException e) {
                    Log.e(LOG_TAG, "", e);
                    return null;
                }
            }

            if (response != null) {
                String contentType = response.getContentType();
                String contentEncoding = response.getContentEncoding();
                byte[] data = response.getData();
                Map<String, String> responseHeaders = response.getHeaders();
                Integer statusCode = response.getStatusCode();
                String reasonPhrase = response.getReasonPhrase();

                ByteArrayInputStream inputStream = (data != null)
                    ? new ByteArrayInputStream(data)
                    : null;

                if (
                    Build.VERSION.SDK_INT >= Build.VERSION_CODES.LOLLIPOP &&
                    statusCode != null &&
                    reasonPhrase != null
                ) {
                    // Add security headers to response
                    responseHeaders = ZikZakSecurityManager.getInstance(webView.getContext())
                        .addSecurityHeadersToResponse(responseHeaders, request.getUrl());

                    return new WebResourceResponse(
                        contentType,
                        contentEncoding,
                        statusCode,
                        reasonPhrase,
                        responseHeaders,
                        inputStream
                    );
                } else {
                    return new WebResourceResponse(
                        contentType,
                        contentEncoding,
                        inputStream
                    );
                }
            }

            return null;
        }

        final String url = request.getUrl();
        String scheme = url.split(":")[0].toLowerCase();
        try {
            scheme = Uri.parse(request.getUrl()).getScheme();
        } catch (Exception ignored) {}

        if (
            webView.customSettings.resourceCustomSchemes != null &&
            webView.customSettings.resourceCustomSchemes.contains(scheme)
        ) {
            CustomSchemeResponse customSchemeResponse = null;
            if (webView.channelDelegate != null) {
                try {
                    customSchemeResponse =
                        webView.channelDelegate.onLoadResourceWithCustomScheme(
                            request
                        );
                } catch (InterruptedException e) {
                    Log.e(LOG_TAG, "", e);
                    return null;
                }
            }

            if (customSchemeResponse != null) {
                WebResourceResponse response = null;
                try {
                    response = webView.contentBlockerHandler.checkUrl(
                        webView,
                        request,
                        customSchemeResponse.getContentType()
                    );
                } catch (Exception e) {
                    Log.e(LOG_TAG, "", e);
                }
                if (response != null) {
                    // Add security headers to content blocker response
                    if (Build.VERSION.SDK_INT >= Build.VERSION_CODES.LOLLIPOP) {
                        return addSecurityHeaders(response, request.getUrl(), webView);
                    }
                    return response;
                }

                WebResourceResponse customResponse = new WebResourceResponse(
                    customSchemeResponse.getContentType(),
                    customSchemeResponse.getContentEncoding(),
                    new ByteArrayInputStream(customSchemeResponse.getData())
                );

                // Add security headers to custom scheme response
                if (Build.VERSION.SDK_INT >= Build.VERSION_CODES.LOLLIPOP) {
                    return addSecurityHeaders(customResponse, request.getUrl(), webView);
                }
                return customResponse;
            }
        }

        WebResourceResponse response = null;
        if (webView.contentBlockerHandler.getRuleList().size() > 0) {
            try {
                response = webView.contentBlockerHandler.checkUrl(
                    webView,
                    request
                );
            } catch (Exception e) {
                Log.e(LOG_TAG, "", e);
            }
        }

        // Add security headers to content blocker response before returning
        if (Build.VERSION.SDK_INT >= Build.VERSION_CODES.LOLLIPOP) {
            return addSecurityHeaders(response, request.getUrl(), webView);
        }
        return response;
    }

    @Override
    public WebResourceResponse shouldInterceptRequest(
        WebView view,
        final String url
    ) {
        WebResourceRequestExt requestExt = new WebResourceRequestExt(
            url,
            null,
            false,
            false,
            true,
            "GET"
        );
        return shouldInterceptRequest(view, requestExt);
    }

    @RequiresApi(api = Build.VERSION_CODES.LOLLIPOP)
    @Override
    public WebResourceResponse shouldInterceptRequest(
        WebView view,
        WebResourceRequest request
    ) {
        WebResourceRequestExt requestExt =
            WebResourceRequestExt.fromWebResourceRequest(request);
        return shouldInterceptRequest(view, requestExt);
    }

    @Override
    public void onFormResubmission(
        final WebView view,
        final Message dontResend,
        final Message resend
    ) {
        final InAppWebView webView = (InAppWebView) view;
        final WebViewChannelDelegate.FormResubmissionCallback callback =
            new WebViewChannelDelegate.FormResubmissionCallback() {
                @Override
                public boolean nonNullSuccess(@NonNull Integer action) {
                    switch (action) {
                        case 0:
                            resend.sendToTarget();
                            break;
                        case 1:
                        default:
                            dontResend.sendToTarget();
                    }
                    return false;
                }

                @Override
                public void defaultBehaviour(@Nullable Integer result) {
                    InAppWebViewClient.super.onFormResubmission(
                        view,
                        dontResend,
                        resend
                    );
                }

                @Override
                public void error(
                    String errorCode,
                    @Nullable String errorMessage,
                    @Nullable Object errorDetails
                ) {
                    Log.e(
                        LOG_TAG,
                        errorCode +
                        ", " +
                        ((errorMessage != null) ? errorMessage : "")
                    );
                    defaultBehaviour(null);
                }
            };

        if (webView.channelDelegate != null) {
            webView.channelDelegate.onFormResubmission(
                webView.getUrl(),
                callback
            );
        } else {
            callback.defaultBehaviour(null);
        }
    }

    @Override
    public void onPageCommitVisible(WebView view, String url) {
        super.onPageCommitVisible(view, url);

        final InAppWebView webView = (InAppWebView) view;
        if (webView.channelDelegate != null) {
            webView.channelDelegate.onPageCommitVisible(url);
        }
    }

    @RequiresApi(api = Build.VERSION_CODES.O)
    @Override
    public boolean onRenderProcessGone(
        WebView view,
        RenderProcessGoneDetail detail
    ) {
        final InAppWebView webView = (InAppWebView) view;

        if (
            webView.customSettings.useOnRenderProcessGone &&
            webView.channelDelegate != null
        ) {
            boolean didCrash = detail.didCrash();
            int rendererPriorityAtExit = detail.rendererPriorityAtExit();
            webView.channelDelegate.onRenderProcessGone(
                didCrash,
                rendererPriorityAtExit
            );
            return true;
        }

        return super.onRenderProcessGone(view, detail);
    }

    @Override
    public void onReceivedLoginRequest(
        WebView view,
        String realm,
        String account,
        String args
    ) {
        final InAppWebView webView = (InAppWebView) view;
        if (webView.channelDelegate != null) {
            webView.channelDelegate.onReceivedLoginRequest(
                realm,
                account,
                args
            );
        }
    }

    @Override
    public void onUnhandledKeyEvent(WebView view, KeyEvent event) {}

    public void dispose() {
        if (inAppBrowserDelegate != null) {
            inAppBrowserDelegate = null;
        }
    }
}
