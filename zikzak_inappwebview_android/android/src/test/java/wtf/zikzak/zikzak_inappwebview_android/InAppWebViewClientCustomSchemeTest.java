package wtf.zikzak.zikzak_inappwebview_android;

import static org.junit.Assert.assertEquals;
import static org.junit.Assert.assertFalse;
import static org.junit.Assert.assertTrue;

import android.content.Context;
import android.webkit.WebViewClient;

import org.junit.Test;
import org.junit.runner.RunWith;
import org.robolectric.RobolectricTestRunner;
import org.robolectric.RuntimeEnvironment;
import org.robolectric.annotation.Config;

import java.nio.ByteBuffer;
import java.util.ArrayList;
import java.util.List;

import io.flutter.plugin.common.BinaryMessageHandler;
import io.flutter.plugin.common.BinaryMessenger;
import io.flutter.plugin.common.BinaryReply;
import io.flutter.plugin.common.MethodChannel;
import wtf.zikzak.zikzak_inappwebview_android.types.WebResourceErrorExt;
import wtf.zikzak.zikzak_inappwebview_android.types.WebResourceRequestExt;
import wtf.zikzak.zikzak_inappwebview_android.webview.WebViewChannelDelegate;

/**
 * Coverage for the blocked-custom-scheme reporting wired by PR #519: an
 * unhandled main-frame custom scheme must reach the host as onLoadStart +
 * onReceivedError (net::ERR_UNKNOWN_URL_SCHEME) and a plain https URL must not.
 *
 * <p>Covers the {@code String} {@code shouldOverrideUrlLoading} overload
 * (InAppWebViewClient.java:255) which funnels into
 * {@code reportUnhandledCustomScheme} (:324). The {@code WebResourceRequest}
 * overload (:162) shares the identical report path.
 */
@RunWith(RobolectricTestRunner.class)
@Config(sdk = {24, 34})
public class InAppWebViewClientCustomSchemeTest {

  @Test
  public void reportsUnhandledCustomSchemeButNotPlainHttp() {
    Context context = RuntimeEnvironment.getApplication();
    InAppWebView webView = new InAppWebView(context);
    webView.customSettings.useShouldOverrideUrlLoading = false;
    RecordingDelegate delegate = new RecordingDelegate(webView);
    webView.channelDelegate = delegate;
    InAppWebViewClient client = new InAppWebViewClient(null);

    // Unhandled custom scheme: intercepted and reported to the host.
    assertTrue(client.shouldOverrideUrlLoading(webView, "myapp://auth/callback?code=abc"));
    assertTrue(delegate.events.contains("onLoadStart:myapp://auth/callback?code=abc"));
    assertTrue(delegate.events.contains(
        "onReceivedError:" + WebViewClient.ERROR_UNSUPPORTED_SCHEME
            + ":net::ERR_UNKNOWN_URL_SCHEME"
            + ":myapp://auth/callback?code=abc:GET"));

    // Plain https is not a custom scheme: allowed through, nothing reported.
    delegate.events.clear();
    assertFalse(client.shouldOverrideUrlLoading(webView, "https://example.com/"));
    assertTrue(delegate.events.isEmpty());
  }

  private static final class RecordingDelegate extends WebViewChannelDelegate {
    final List<String> events = new ArrayList<>();

    RecordingDelegate(InAppWebView webView) {
      super(webView, new MethodChannel(new NoOpMessenger(), "test-recording"));
    }

    @Override
    public void onLoadStart(String url) {
      events.add("onLoadStart:" + url);
    }

    @Override
    public void onReceivedError(WebResourceRequestExt request, WebResourceErrorExt error) {
      events.add("onReceivedError:" + error.getType() + ":" + error.getDescription()
          + ":" + request.getUrl() + ":" + request.getMethod());
    }
  }

  private static final class NoOpMessenger implements BinaryMessenger {
    @Override
    public void send(String channel, ByteBuffer message) {}

    @Override
    public void send(String channel, ByteBuffer message, BinaryReply callback) {}

    @Override
    public void setMessageHandler(String channel, BinaryMessageHandler handler) {}
  }
}