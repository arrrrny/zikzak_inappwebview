// Migrated from @ExchangeableObject codegen by zorphy_migrator — post-processed
// for zikzak_inappwebview: platform-native SslErrorType wire glue.

import 'package:flutter/foundation.dart';
import 'package:zorphy_annotation/zorphy_annotation.dart';

import '../enums/ssl_error_type.dart';

part 'ssl_error.zorphy.dart';

///Class that represents an SSL Error.
abstract interface class _$SslErrorRich {
  SslErrorType? get code;
}

@ZorphyValue()
abstract class $SslError implements _$SslErrorRich {
  ///Primary code error associated to the server SSL certificate.
  ///It represents the most severe SSL error.
  @ZorphyField(wireName: 'code')
  Object? get codeWire;

  @override
  SslErrorType? get code => _codeFromJson(codeWire);

  ///The message associated to the [code].
  String? get message;
}

///SslErrorType wire values are platform-dependent (the old ExchangeableEnum
///codegen dispatched on `defaultTargetPlatform`): iOS/macOS send the
///`SecTrustResultType`-derived ints, Android sends the `SSL_ERROR_*` ints.
///These helpers replicate the old `toNativeValue`/`fromNativeValue` switch so
///the wire is unchanged.
SslErrorType? _codeFromJson(Object? value) {
  if (value is! int) return null;
  switch (defaultTargetPlatform) {
    case TargetPlatform.iOS:
    case TargetPlatform.macOS:
      return switch (value) {
        0 => SslErrorType.INVALID,
        3 => SslErrorType.DENY,
        4 => SslErrorType.UNSPECIFIED,
        5 => SslErrorType.RECOVERABLE_TRUST_FAILURE,
        6 => SslErrorType.FATAL_TRUST_FAILURE,
        7 => SslErrorType.OTHER_ERROR,
        _ => null,
      };
    case TargetPlatform.android:
      return switch (value) {
        0 => SslErrorType.NOT_YET_VALID,
        1 => SslErrorType.EXPIRED,
        2 => SslErrorType.IDMISMATCH,
        3 => SslErrorType.UNTRUSTED,
        4 => SslErrorType.DATE_INVALID,
        5 => SslErrorType.INVALID,
        _ => null,
      };
    default:
      return null;
  }
}

