// Bug #481 regression contract: the `createPdf` whole-document fallback guard
// must reach `CGRect.isNull` through the optional.
//
// `WKPDFConfiguration.h` declares `rect` as `NS_REFINED_FOR_SWIFT`, so the
// Swift overlay re-declares it as `CGRect?`. The original #1218 guard
// `pdfConfiguration.rect.isNull` therefore does not typecheck on any SDK —
// `CGRect.isNull` is a member of the wrapped `CGRect`, not of the optional
// (issue #481, consumer report arrrrny/zuraffa#2268). The corrected guard
// covers the genuinely-unset case with `== nil` and reaches `isNull` through
// the optional with `?.isNull == true`.
//
// This is enforced as a source scan so the illegal shape cannot silently
// return; it is executable on any host (no Xcode required).
import 'package:flutter_test/flutter_test.dart';

import 'support/swift_source.dart';

void main() {
  test(
    'createPdf fallback unwraps the optional rect before .isNull (#481)',
    () {
      final code = stripSwiftNonCode(sourceFile().readAsStringSync());

      // The corrected guard is present: the unset case and the optional-chained
      // isNull reach.
      expect(
        code.contains(
          'if pdfConfiguration.rect == nil || pdfConfiguration.rect == .zero '
          '|| pdfConfiguration.rect?.isNull == true {',
        ),
        isTrue,
        reason: 'the #481 corrected createPdf rect guard is missing',
      );

      // The illegal shape is gone: a direct `.rect.isNull` reach (no `?`) does
      // not compile against the `CGRect?` Swift overlay.
      expect(
        code.contains('pdfConfiguration.rect.isNull'),
        isFalse,
        reason:
            'the non-compiling `pdfConfiguration.rect.isNull` reach returned',
      );
    },
  );
}
