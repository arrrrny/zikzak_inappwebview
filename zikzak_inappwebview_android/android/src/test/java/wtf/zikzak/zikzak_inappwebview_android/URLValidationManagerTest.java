package wtf.zikzak.zikzak_inappwebview_android;

import static org.junit.Assert.assertFalse;
import static org.junit.Assert.assertTrue;

import org.junit.Test;
import org.junit.runner.RunWith;
import org.robolectric.RobolectricTestRunner;
import org.robolectric.annotation.Config;

import wtf.zikzak.zikzak_inappwebview_android.security.URLValidationManager;

@RunWith(RobolectricTestRunner.class)
@Config(sdk = {24, 34})
public class URLValidationManagerTest {
  private final URLValidationManager validator = new URLValidationManager();

  @Test
  public void appSpecificSchemesAreCustomButStillNotSafeToLoad() {
    String url = "myapp://auth/callback?code=abc";

    assertTrue(validator.isCustomScheme(url));
    assertFalse(validator.validateURL(url).allowed);
  }

  @Test
  public void safeBlockedAndSchemelessUrlsAreNotCustom() {
    assertFalse(validator.isCustomScheme("https://example.com"));
    assertFalse(validator.isCustomScheme("about:blank"));
    assertFalse(validator.isCustomScheme("JavaScript:alert(1)"));
    assertFalse(validator.isCustomScheme("/relative/path"));
  }

  @Test
  public void customValidatorAllowingACustomSchemeIsNotReportedAsUnhandled() {
    // A host-installed validator that allows a custom scheme must not be
    // re-reported as an unhandled custom scheme (ERR_UNKNOWN_URL_SCHEME).
    validator.setCustomValidator(url -> new URLValidationManager.ValidationResult(true, null));
    assertFalse(validator.isCustomScheme("myapp://auth/callback?code=abc"));
  }

  @Test
  public void customValidatorDisallowingACustomSchemeStillBlocksIt() {
    validator.setCustomValidator(url -> new URLValidationManager.ValidationResult(false, "blocked"));
    assertFalse(validator.isCustomScheme("myapp://auth/callback?code=abc"));
    assertFalse(validator.validateURL("myapp://auth/callback?code=abc").allowed);
  }
}
