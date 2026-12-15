// dart format width=80
part of 'css_link_html_tag_attributes.dart';

// ignore_for_file: UNNECESSARY_CAST
// ignore_for_file: type=lint
final class _ZorphyCopyWithSentinel {
  const _ZorphyCopyWithSentinel();
}

const Object _sentinel = _ZorphyCopyWithSentinel();
bool _zorphyCopyWithIdentical(Object? a, Object? b) {
  return identical(a, b);
}

final class CSSLinkHtmlTagAttributes
    implements
        ZorphyValueBase,
        ZorphyBoundedWireEncodable,
        _$CSSLinkHtmlTagAttributesRich {
  const CSSLinkHtmlTagAttributes.fromTrusted({
    this.id,
    this.media,
    this.crossOriginWire,
    this.integrity,
    this.referrerPolicyWire,
    this.disabled,
    this.alternate,
    this.title,
  });

  final String? id;

  final String? media;

  final Object? crossOriginWire;

  final String? integrity;

  final Object? referrerPolicyWire;

  final bool? disabled;

  final bool? alternate;

  final String? title;

  static const CSSLinkHtmlTagAttributesLenses lenses =
      CSSLinkHtmlTagAttributesLenses();

  static const String idPointer = '/id';

  static const String mediaPointer = '/media';

  static const String crossOriginWirePointer = '/crossOrigin';

  static const String integrityPointer = '/integrity';

  static const String referrerPolicyWirePointer = '/referrerPolicy';

  static const String disabledPointer = '/disabled';

  static const String alternatePointer = '/alternate';

  static const String titlePointer = '/title';

  CSSLinkHtmlTagAttributesCopyWith get copyWith =>
      _CSSLinkHtmlTagAttributesCopyWith(this);

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) return true;
    return other is CSSLinkHtmlTagAttributes &&
        this.id == other.id &&
        this.media == other.media &&
        this.crossOriginWire == other.crossOriginWire &&
        this.integrity == other.integrity &&
        this.referrerPolicyWire == other.referrerPolicyWire &&
        this.disabled == other.disabled &&
        this.alternate == other.alternate &&
        this.title == other.title;
  }

  @override
  int get hashCode => Object.hashAll([
    id,
    media,
    crossOriginWire,
    integrity,
    referrerPolicyWire,
    disabled,
    alternate,
    title,
  ]);

  @override
  String toString() =>
      'CSSLinkHtmlTagAttributes(id: ${id}, media: ${media}, crossOriginWire: ${crossOriginWire}, integrity: ${integrity}, referrerPolicyWire: ${referrerPolicyWire}, disabled: ${disabled}, alternate: ${alternate}, title: ${title})';

  CrossOrigin? get crossOrigin => _crossOriginFromJson(crossOriginWire);

  ReferrerPolicy? get referrerPolicy =>
      _referrerPolicyFromJson(referrerPolicyWire);

  static ZorphyBoundaryResult<CSSLinkHtmlTagAttributes> fromWire(
    Map<String, Object?> raw, {
    ZorphyWireMode mode = ZorphyWireMode.tolerant,
    int depth = 0,
    int maxDepth = 64,
  }) {
    final violations = <FieldViolation>[];
    var rawMap = raw;
    final persistedVersion = rawMap['schemaVersion'] ?? 1;
    if (persistedVersion is! int) {
      violations.add(
        FieldViolation(
          path: '/schemaVersion',
          expected: 'int',
          actual: _boundaryDescribe(persistedVersion),
        ),
      );
    } else if (persistedVersion > 1) {
      violations.add(
        FieldViolation(
          path: '/schemaVersion',
          expected: 'int <= 1',
          actual: _boundaryDescribe(persistedVersion),
        ),
      );
    } else if (persistedVersion < 1) {
      rawMap = rawMap;
    }
    if (rawMap.containsKey('schemaVersion')) {
      rawMap = Map<String, Object?>.of(rawMap)..remove('schemaVersion');
    }
    if (depth > maxDepth) {
      return BoundaryErr<CSSLinkHtmlTagAttributes>(
        targetType: 'CSSLinkHtmlTagAttributes',
        violations: <FieldViolation>[
          FieldViolation(
            path: '',
            expected: 'depth <= $maxDepth',
            actual: 'depth $depth',
            code: 'max_depth_exceeded',
          ),
        ],
      );
    }
    if (mode == ZorphyWireMode.strict) {
      for (final key in rawMap.keys) {
        if (!<String>{
          'id',
          'media',
          'crossOrigin',
          'integrity',
          'referrerPolicy',
          'disabled',
          'alternate',
          'title',
        }.contains(key)) {
          violations.add(
            FieldViolation(
              path: '/${ZorphyPatchWire.pointerToken(key)}',
              expected: 'a declared field',
              actual: 'unknown key',
              code: 'unknown_field',
            ),
          );
        }
      }
    }
    final Object? raw_id = rawMap['id'];
    String? _id;
    if (raw_id != null) {
      _id = _boundaryAs<String>(raw_id, idPointer, violations);
    }
    final Object? raw_media = rawMap['media'];
    String? _media;
    if (raw_media != null) {
      _media = _boundaryAs<String>(raw_media, mediaPointer, violations);
    }
    final Object? raw_crossOriginWire = rawMap['crossOrigin'];
    Object? _crossOriginWire;
    if (raw_crossOriginWire != null) {
      _crossOriginWire = _boundaryAs<Object>(
        raw_crossOriginWire,
        crossOriginWirePointer,
        violations,
      );
    }
    final Object? raw_integrity = rawMap['integrity'];
    String? _integrity;
    if (raw_integrity != null) {
      _integrity = _boundaryAs<String>(
        raw_integrity,
        integrityPointer,
        violations,
      );
    }
    final Object? raw_referrerPolicyWire = rawMap['referrerPolicy'];
    Object? _referrerPolicyWire;
    if (raw_referrerPolicyWire != null) {
      _referrerPolicyWire = _boundaryAs<Object>(
        raw_referrerPolicyWire,
        referrerPolicyWirePointer,
        violations,
      );
    }
    final Object? raw_disabled = rawMap['disabled'];
    bool? _disabled;
    if (raw_disabled != null) {
      _disabled = _boundaryAs<bool>(raw_disabled, disabledPointer, violations);
    }
    final Object? raw_alternate = rawMap['alternate'];
    bool? _alternate;
    if (raw_alternate != null) {
      _alternate = _boundaryAs<bool>(
        raw_alternate,
        alternatePointer,
        violations,
      );
    }
    final Object? raw_title = rawMap['title'];
    String? _title;
    if (raw_title != null) {
      _title = _boundaryAs<String>(raw_title, titlePointer, violations);
    }
    if (violations.isNotEmpty) {
      return BoundaryErr<CSSLinkHtmlTagAttributes>(
        targetType: 'CSSLinkHtmlTagAttributes',
        violations: violations,
      );
    }
    return BoundaryOk<CSSLinkHtmlTagAttributes>(
      CSSLinkHtmlTagAttributes.fromTrusted(
        id: _id,
        media: _media,
        crossOriginWire: _crossOriginWire,
        integrity: _integrity,
        referrerPolicyWire: _referrerPolicyWire,
        disabled: _disabled,
        alternate: _alternate,
        title: _title,
      ),
    );
  }

  Map<String, Object?> toWire({int depth = 0, int maxDepth = 64}) {
    if (depth > maxDepth) {
      throw StateError(
        'max_depth_exceeded: depth $depth > maxDepth $maxDepth while encoding CSSLinkHtmlTagAttributes',
      );
    }
    final map = <String, Object?>{};
    final _id = this.id;
    if (_id != null) {
      map['id'] = _id;
    }
    final _media = this.media;
    if (_media != null) {
      map['media'] = _media;
    }
    final _crossOriginWire = this.crossOriginWire;
    if (_crossOriginWire != null) {
      map['crossOrigin'] = _crossOriginWire;
    }
    final _integrity = this.integrity;
    if (_integrity != null) {
      map['integrity'] = _integrity;
    }
    final _referrerPolicyWire = this.referrerPolicyWire;
    if (_referrerPolicyWire != null) {
      map['referrerPolicy'] = _referrerPolicyWire;
    }
    final _disabled = this.disabled;
    if (_disabled != null) {
      map['disabled'] = _disabled;
    }
    final _alternate = this.alternate;
    if (_alternate != null) {
      map['alternate'] = _alternate;
    }
    final _title = this.title;
    if (_title != null) {
      map['title'] = _title;
    }
    return map;
  }

  static ZorphyBoundaryResult<CSSLinkHtmlTagAttributes> fromJson(
    Map<String, dynamic> json,
  ) {
    return CSSLinkHtmlTagAttributes.fromWire(json);
  }

  Map<String, dynamic> toJson() {
    return toWire();
  }

  /// Resolves a JSON Pointer into a [ZorphyLens] over [CSSLinkHtmlTagAttributes].
  ///
  /// One switch step per segment, so a pointer costs O(depth)
  /// — no regex, no mirrors, no reflective lookup.
  ///
  /// A pointer this node does not carry answers `null`.
  static ZorphyLens<CSSLinkHtmlTagAttributes, Object?>? resolvePath(
    String pointer,
  ) {
    return switch (pointer) {
      idPointer => ZorphyLens<CSSLinkHtmlTagAttributes, Object?>(
        path: idPointer,
        get: (root) => root.id,
        set: (root, value) => root.copyWith(id: value as String?),
      ),
      mediaPointer => ZorphyLens<CSSLinkHtmlTagAttributes, Object?>(
        path: mediaPointer,
        get: (root) => root.media,
        set: (root, value) => root.copyWith(media: value as String?),
      ),
      crossOriginWirePointer => ZorphyLens<CSSLinkHtmlTagAttributes, Object?>(
        path: crossOriginWirePointer,
        get: (root) => root.crossOriginWire,
        set: (root, value) => root.copyWith(crossOriginWire: value as Object?),
      ),
      integrityPointer => ZorphyLens<CSSLinkHtmlTagAttributes, Object?>(
        path: integrityPointer,
        get: (root) => root.integrity,
        set: (root, value) => root.copyWith(integrity: value as String?),
      ),
      referrerPolicyWirePointer =>
        ZorphyLens<CSSLinkHtmlTagAttributes, Object?>(
          path: referrerPolicyWirePointer,
          get: (root) => root.referrerPolicyWire,
          set: (root, value) =>
              root.copyWith(referrerPolicyWire: value as Object?),
        ),
      disabledPointer => ZorphyLens<CSSLinkHtmlTagAttributes, Object?>(
        path: disabledPointer,
        get: (root) => root.disabled,
        set: (root, value) => root.copyWith(disabled: value as bool?),
      ),
      alternatePointer => ZorphyLens<CSSLinkHtmlTagAttributes, Object?>(
        path: alternatePointer,
        get: (root) => root.alternate,
        set: (root, value) => root.copyWith(alternate: value as bool?),
      ),
      titlePointer => ZorphyLens<CSSLinkHtmlTagAttributes, Object?>(
        path: titlePointer,
        get: (root) => root.title,
        set: (root, value) => root.copyWith(title: value as String?),
      ),
      _ => null,
    };
  }
}

abstract interface class CSSLinkHtmlTagAttributesCopyWith {
  CSSLinkHtmlTagAttributes call({
    String? id,
    String? media,
    Object? crossOriginWire,
    String? integrity,
    Object? referrerPolicyWire,
    bool? disabled,
    bool? alternate,
    String? title,
  });
}

final class _CSSLinkHtmlTagAttributesCopyWith
    implements CSSLinkHtmlTagAttributesCopyWith {
  const _CSSLinkHtmlTagAttributesCopyWith(this._value);

  final CSSLinkHtmlTagAttributes _value;

  @override
  CSSLinkHtmlTagAttributes call({
    Object? id = _sentinel,
    Object? media = _sentinel,
    Object? crossOriginWire = _sentinel,
    Object? integrity = _sentinel,
    Object? referrerPolicyWire = _sentinel,
    Object? disabled = _sentinel,
    Object? alternate = _sentinel,
    Object? title = _sentinel,
  }) {
    _value;
    return CSSLinkHtmlTagAttributes.fromTrusted(
      id: _zorphyCopyWithIdentical(id, _sentinel) ? _value.id : id as String?,
      media: _zorphyCopyWithIdentical(media, _sentinel)
          ? _value.media
          : media as String?,
      crossOriginWire: _zorphyCopyWithIdentical(crossOriginWire, _sentinel)
          ? _value.crossOriginWire
          : crossOriginWire as Object?,
      integrity: _zorphyCopyWithIdentical(integrity, _sentinel)
          ? _value.integrity
          : integrity as String?,
      referrerPolicyWire:
          _zorphyCopyWithIdentical(referrerPolicyWire, _sentinel)
          ? _value.referrerPolicyWire
          : referrerPolicyWire as Object?,
      disabled: _zorphyCopyWithIdentical(disabled, _sentinel)
          ? _value.disabled
          : disabled as bool?,
      alternate: _zorphyCopyWithIdentical(alternate, _sentinel)
          ? _value.alternate
          : alternate as bool?,
      title: _zorphyCopyWithIdentical(title, _sentinel)
          ? _value.title
          : title as String?,
    );
  }
}

class CSSLinkHtmlTagAttributesMockData {
  CSSLinkHtmlTagAttributesMockData._();

  static CSSLinkHtmlTagAttributes single({int seed = 0, int depth = 0}) {
    return CSSLinkHtmlTagAttributes.fromTrusted(
      id: 'id-${seed}',
      media: 'media-${seed}',
      integrity: 'integrity-${seed}',
      disabled: seed.isEven,
      alternate: seed.isEven,
      title: 'title-${seed}',
    );
  }

  static CSSLinkHtmlTagAttributes? maybeSingle({int seed = 0, int depth = 0}) {
    try {
      return single(seed: seed, depth: depth);
    } on UnsupportedError {
      return null;
    }
  }

  static List<CSSLinkHtmlTagAttributes> list({int count = 10}) {
    return List<CSSLinkHtmlTagAttributes>.generate(
      count,
      (index) => single(seed: index),
    );
  }
}

String _boundaryDescribe(Object? value) {
  if (value == null) return 'null';
  final text = value.toString();
  final clipped = text.length > 60 ? '${text.substring(0, 60)}…' : text;
  return '${value.runtimeType} ("$clipped")';
}

T? _boundaryAs<T>(Object? value, String path, List<FieldViolation> violations) {
  if (value is T) return value;
  violations.add(
    FieldViolation(
      path: path,
      expected: '$T',
      actual: _boundaryDescribe(value),
    ),
  );
  return null;
}

/// Typed lenses over [CSSLinkHtmlTagAttributes] — one per writable field.
///
/// Compose with `then` to reach a nested value:
/// `CSSLinkHtmlTagAttributes.lenses.<field>.then(<Nested>.lenses.<leaf>)`.
final class CSSLinkHtmlTagAttributesLenses {
  const CSSLinkHtmlTagAttributesLenses();

  ZorphyLens<CSSLinkHtmlTagAttributes, String?> get id =>
      const ZorphyLens<CSSLinkHtmlTagAttributes, String?>(
        path: CSSLinkHtmlTagAttributes.idPointer,
        get: _getId,
        set: _setId,
      );

  static String? _getId(CSSLinkHtmlTagAttributes root) => root.id;

  static CSSLinkHtmlTagAttributes _setId(
    CSSLinkHtmlTagAttributes root,
    String? value,
  ) => root.copyWith(id: value);

  ZorphyLens<CSSLinkHtmlTagAttributes, String?> get media =>
      const ZorphyLens<CSSLinkHtmlTagAttributes, String?>(
        path: CSSLinkHtmlTagAttributes.mediaPointer,
        get: _getMedia,
        set: _setMedia,
      );

  static String? _getMedia(CSSLinkHtmlTagAttributes root) => root.media;

  static CSSLinkHtmlTagAttributes _setMedia(
    CSSLinkHtmlTagAttributes root,
    String? value,
  ) => root.copyWith(media: value);

  ZorphyLens<CSSLinkHtmlTagAttributes, Object?> get crossOriginWire =>
      const ZorphyLens<CSSLinkHtmlTagAttributes, Object?>(
        path: CSSLinkHtmlTagAttributes.crossOriginWirePointer,
        get: _getCrossOriginWire,
        set: _setCrossOriginWire,
      );

  static Object? _getCrossOriginWire(CSSLinkHtmlTagAttributes root) =>
      root.crossOriginWire;

  static CSSLinkHtmlTagAttributes _setCrossOriginWire(
    CSSLinkHtmlTagAttributes root,
    Object? value,
  ) => root.copyWith(crossOriginWire: value);

  ZorphyLens<CSSLinkHtmlTagAttributes, String?> get integrity =>
      const ZorphyLens<CSSLinkHtmlTagAttributes, String?>(
        path: CSSLinkHtmlTagAttributes.integrityPointer,
        get: _getIntegrity,
        set: _setIntegrity,
      );

  static String? _getIntegrity(CSSLinkHtmlTagAttributes root) => root.integrity;

  static CSSLinkHtmlTagAttributes _setIntegrity(
    CSSLinkHtmlTagAttributes root,
    String? value,
  ) => root.copyWith(integrity: value);

  ZorphyLens<CSSLinkHtmlTagAttributes, Object?> get referrerPolicyWire =>
      const ZorphyLens<CSSLinkHtmlTagAttributes, Object?>(
        path: CSSLinkHtmlTagAttributes.referrerPolicyWirePointer,
        get: _getReferrerPolicyWire,
        set: _setReferrerPolicyWire,
      );

  static Object? _getReferrerPolicyWire(CSSLinkHtmlTagAttributes root) =>
      root.referrerPolicyWire;

  static CSSLinkHtmlTagAttributes _setReferrerPolicyWire(
    CSSLinkHtmlTagAttributes root,
    Object? value,
  ) => root.copyWith(referrerPolicyWire: value);

  ZorphyLens<CSSLinkHtmlTagAttributes, bool?> get disabled =>
      const ZorphyLens<CSSLinkHtmlTagAttributes, bool?>(
        path: CSSLinkHtmlTagAttributes.disabledPointer,
        get: _getDisabled,
        set: _setDisabled,
      );

  static bool? _getDisabled(CSSLinkHtmlTagAttributes root) => root.disabled;

  static CSSLinkHtmlTagAttributes _setDisabled(
    CSSLinkHtmlTagAttributes root,
    bool? value,
  ) => root.copyWith(disabled: value);

  ZorphyLens<CSSLinkHtmlTagAttributes, bool?> get alternate =>
      const ZorphyLens<CSSLinkHtmlTagAttributes, bool?>(
        path: CSSLinkHtmlTagAttributes.alternatePointer,
        get: _getAlternate,
        set: _setAlternate,
      );

  static bool? _getAlternate(CSSLinkHtmlTagAttributes root) => root.alternate;

  static CSSLinkHtmlTagAttributes _setAlternate(
    CSSLinkHtmlTagAttributes root,
    bool? value,
  ) => root.copyWith(alternate: value);

  ZorphyLens<CSSLinkHtmlTagAttributes, String?> get title =>
      const ZorphyLens<CSSLinkHtmlTagAttributes, String?>(
        path: CSSLinkHtmlTagAttributes.titlePointer,
        get: _getTitle,
        set: _setTitle,
      );

  static String? _getTitle(CSSLinkHtmlTagAttributes root) => root.title;

  static CSSLinkHtmlTagAttributes _setTitle(
    CSSLinkHtmlTagAttributes root,
    String? value,
  ) => root.copyWith(title: value);
}

/// Typed field descriptors over [CSSLinkHtmlTagAttributes] — one
/// `ZorphyField` per payload field, inherited fields
/// included (issue #247).
///
/// Query with the predicate methods, sort with `asc` /
/// `desc`, resolve wire pointers through
/// `CSSLinkHtmlTagAttributesFields.all`.
abstract final class CSSLinkHtmlTagAttributesFields {
  static const ZorphyField<CSSLinkHtmlTagAttributes, String?> id =
      ZorphyField<CSSLinkHtmlTagAttributes, String?>(
        name: 'id',
        jsonKey: 'id',
        pointer: CSSLinkHtmlTagAttributes.idPointer,
        get: _getId,
        set: _setId,
      );

  static const ZorphyField<CSSLinkHtmlTagAttributes, String?> media =
      ZorphyField<CSSLinkHtmlTagAttributes, String?>(
        name: 'media',
        jsonKey: 'media',
        pointer: CSSLinkHtmlTagAttributes.mediaPointer,
        get: _getMedia,
        set: _setMedia,
      );

  static const ZorphyField<CSSLinkHtmlTagAttributes, Object?> crossOriginWire =
      ZorphyField<CSSLinkHtmlTagAttributes, Object?>(
        name: 'crossOriginWire',
        jsonKey: 'crossOrigin',
        pointer: CSSLinkHtmlTagAttributes.crossOriginWirePointer,
        wireName: 'crossOrigin',
        get: _getCrossOriginWire,
        set: _setCrossOriginWire,
      );

  static const ZorphyField<CSSLinkHtmlTagAttributes, String?> integrity =
      ZorphyField<CSSLinkHtmlTagAttributes, String?>(
        name: 'integrity',
        jsonKey: 'integrity',
        pointer: CSSLinkHtmlTagAttributes.integrityPointer,
        get: _getIntegrity,
        set: _setIntegrity,
      );

  static const ZorphyField<CSSLinkHtmlTagAttributes, Object?>
  referrerPolicyWire = ZorphyField<CSSLinkHtmlTagAttributes, Object?>(
    name: 'referrerPolicyWire',
    jsonKey: 'referrerPolicy',
    pointer: CSSLinkHtmlTagAttributes.referrerPolicyWirePointer,
    wireName: 'referrerPolicy',
    get: _getReferrerPolicyWire,
    set: _setReferrerPolicyWire,
  );

  static const ZorphyField<CSSLinkHtmlTagAttributes, bool?> disabled =
      ZorphyField<CSSLinkHtmlTagAttributes, bool?>(
        name: 'disabled',
        jsonKey: 'disabled',
        pointer: CSSLinkHtmlTagAttributes.disabledPointer,
        get: _getDisabled,
        set: _setDisabled,
      );

  static const ZorphyField<CSSLinkHtmlTagAttributes, bool?> alternate =
      ZorphyField<CSSLinkHtmlTagAttributes, bool?>(
        name: 'alternate',
        jsonKey: 'alternate',
        pointer: CSSLinkHtmlTagAttributes.alternatePointer,
        get: _getAlternate,
        set: _setAlternate,
      );

  static const ZorphyField<CSSLinkHtmlTagAttributes, String?> title =
      ZorphyField<CSSLinkHtmlTagAttributes, String?>(
        name: 'title',
        jsonKey: 'title',
        pointer: CSSLinkHtmlTagAttributes.titlePointer,
        get: _getTitle,
        set: _setTitle,
      );

  static final List<ZorphyField<CSSLinkHtmlTagAttributes, Object?>> all =
      List.unmodifiable([
        id.asObject,
        media.asObject,
        crossOriginWire.asObject,
        integrity.asObject,
        referrerPolicyWire.asObject,
        disabled.asObject,
        alternate.asObject,
        title.asObject,
      ]);

  static String? _getId(CSSLinkHtmlTagAttributes root) => root.id;

  static CSSLinkHtmlTagAttributes _setId(
    CSSLinkHtmlTagAttributes root,
    String? value,
  ) => root.copyWith(id: value);

  static String? _getMedia(CSSLinkHtmlTagAttributes root) => root.media;

  static CSSLinkHtmlTagAttributes _setMedia(
    CSSLinkHtmlTagAttributes root,
    String? value,
  ) => root.copyWith(media: value);

  static Object? _getCrossOriginWire(CSSLinkHtmlTagAttributes root) =>
      root.crossOriginWire;

  static CSSLinkHtmlTagAttributes _setCrossOriginWire(
    CSSLinkHtmlTagAttributes root,
    Object? value,
  ) => root.copyWith(crossOriginWire: value);

  static String? _getIntegrity(CSSLinkHtmlTagAttributes root) => root.integrity;

  static CSSLinkHtmlTagAttributes _setIntegrity(
    CSSLinkHtmlTagAttributes root,
    String? value,
  ) => root.copyWith(integrity: value);

  static Object? _getReferrerPolicyWire(CSSLinkHtmlTagAttributes root) =>
      root.referrerPolicyWire;

  static CSSLinkHtmlTagAttributes _setReferrerPolicyWire(
    CSSLinkHtmlTagAttributes root,
    Object? value,
  ) => root.copyWith(referrerPolicyWire: value);

  static bool? _getDisabled(CSSLinkHtmlTagAttributes root) => root.disabled;

  static CSSLinkHtmlTagAttributes _setDisabled(
    CSSLinkHtmlTagAttributes root,
    bool? value,
  ) => root.copyWith(disabled: value);

  static bool? _getAlternate(CSSLinkHtmlTagAttributes root) => root.alternate;

  static CSSLinkHtmlTagAttributes _setAlternate(
    CSSLinkHtmlTagAttributes root,
    bool? value,
  ) => root.copyWith(alternate: value);

  static String? _getTitle(CSSLinkHtmlTagAttributes root) => root.title;

  static CSSLinkHtmlTagAttributes _setTitle(
    CSSLinkHtmlTagAttributes root,
    String? value,
  ) => root.copyWith(title: value);
}
