// dart format width=80
part of 'proxy_rule.dart';

// ignore_for_file: UNNECESSARY_CAST
// ignore_for_file: type=lint
final class _ZorphyCopyWithSentinel {
  const _ZorphyCopyWithSentinel();
}

const Object _sentinel = _ZorphyCopyWithSentinel();
bool _zorphyCopyWithIdentical(Object? a, Object? b) {
  return identical(a, b);
}

final class ProxyRule
    implements ZorphyValueBase, ZorphyBoundedWireEncodable, _$ProxyRuleRich {
  const ProxyRule.fromTrusted({this.urlWire, this.schemeFilterWire});

  final Object? urlWire;

  final Object? schemeFilterWire;

  static const ProxyRuleLenses lenses = ProxyRuleLenses();

  static const String urlWirePointer = '/url';

  static const String schemeFilterWirePointer = '/schemeFilter';

  ProxyRuleCopyWith get copyWith => _ProxyRuleCopyWith(this);

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) return true;
    return other is ProxyRule &&
        this.urlWire == other.urlWire &&
        this.schemeFilterWire == other.schemeFilterWire;
  }

  @override
  int get hashCode => Object.hashAll([urlWire, schemeFilterWire]);

  @override
  String toString() =>
      'ProxyRule(urlWire: ${urlWire}, schemeFilterWire: ${schemeFilterWire})';

  WebUri get url => _urlFromJson(urlWire);

  ProxySchemeFilter? get schemeFilter =>
      _schemeFilterFromJson(schemeFilterWire);

  static ZorphyBoundaryResult<ProxyRule> fromWire(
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
      return BoundaryErr<ProxyRule>(
        targetType: 'ProxyRule',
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
        if (!<String>{'url', 'schemeFilter'}.contains(key)) {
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
    final Object? raw_urlWire = rawMap['url'];
    Object? _urlWire;
    if (raw_urlWire != null) {
      _urlWire = _boundaryAs<Object>(raw_urlWire, urlWirePointer, violations);
    }
    final Object? raw_schemeFilterWire = rawMap['schemeFilter'];
    Object? _schemeFilterWire;
    if (raw_schemeFilterWire != null) {
      _schemeFilterWire = _boundaryAs<Object>(
        raw_schemeFilterWire,
        schemeFilterWirePointer,
        violations,
      );
    }
    if (violations.isNotEmpty) {
      return BoundaryErr<ProxyRule>(
        targetType: 'ProxyRule',
        violations: violations,
      );
    }
    return BoundaryOk<ProxyRule>(
      ProxyRule.fromTrusted(
        urlWire: _urlWire,
        schemeFilterWire: _schemeFilterWire,
      ),
    );
  }

  Map<String, Object?> toWire({int depth = 0, int maxDepth = 64}) {
    if (depth > maxDepth) {
      throw StateError(
        'max_depth_exceeded: depth $depth > maxDepth $maxDepth while encoding ProxyRule',
      );
    }
    final map = <String, Object?>{};
    final _urlWire = this.urlWire;
    if (_urlWire != null) {
      map['url'] = _urlWire;
    }
    final _schemeFilterWire = this.schemeFilterWire;
    if (_schemeFilterWire != null) {
      map['schemeFilter'] = _schemeFilterWire;
    }
    return map;
  }

  static ZorphyBoundaryResult<ProxyRule> fromJson(Map<String, dynamic> json) {
    return ProxyRule.fromWire(json);
  }

  Map<String, dynamic> toJson() {
    return toWire();
  }

  /// Resolves a JSON Pointer into a [ZorphyLens] over [ProxyRule].
  ///
  /// One switch step per segment, so a pointer costs O(depth)
  /// — no regex, no mirrors, no reflective lookup.
  ///
  /// A pointer this node does not carry answers `null`.
  static ZorphyLens<ProxyRule, Object?>? resolvePath(String pointer) {
    return switch (pointer) {
      urlWirePointer => ZorphyLens<ProxyRule, Object?>(
        path: urlWirePointer,
        get: (root) => root.urlWire,
        set: (root, value) => root.copyWith(urlWire: value as Object?),
      ),
      schemeFilterWirePointer => ZorphyLens<ProxyRule, Object?>(
        path: schemeFilterWirePointer,
        get: (root) => root.schemeFilterWire,
        set: (root, value) => root.copyWith(schemeFilterWire: value as Object?),
      ),
      _ => null,
    };
  }
}

abstract interface class ProxyRuleCopyWith {
  ProxyRule call({Object? urlWire, Object? schemeFilterWire});
}

final class _ProxyRuleCopyWith implements ProxyRuleCopyWith {
  const _ProxyRuleCopyWith(this._value);

  final ProxyRule _value;

  @override
  ProxyRule call({
    Object? urlWire = _sentinel,
    Object? schemeFilterWire = _sentinel,
  }) {
    _value;
    return ProxyRule.fromTrusted(
      urlWire: _zorphyCopyWithIdentical(urlWire, _sentinel)
          ? _value.urlWire
          : urlWire as Object?,
      schemeFilterWire: _zorphyCopyWithIdentical(schemeFilterWire, _sentinel)
          ? _value.schemeFilterWire
          : schemeFilterWire as Object?,
    );
  }
}

class ProxyRuleMockData {
  ProxyRuleMockData._();

  static ProxyRule single({int seed = 0, int depth = 0}) {
    return ProxyRule.fromTrusted();
  }

  static ProxyRule? maybeSingle({int seed = 0, int depth = 0}) {
    try {
      return single(seed: seed, depth: depth);
    } on UnsupportedError {
      return null;
    }
  }

  static List<ProxyRule> list({int count = 10}) {
    return List<ProxyRule>.generate(count, (index) => single(seed: index));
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

/// Typed lenses over [ProxyRule] — one per writable field.
///
/// Compose with `then` to reach a nested value:
/// `ProxyRule.lenses.<field>.then(<Nested>.lenses.<leaf>)`.
final class ProxyRuleLenses {
  const ProxyRuleLenses();

  ZorphyLens<ProxyRule, Object?> get urlWire =>
      const ZorphyLens<ProxyRule, Object?>(
        path: ProxyRule.urlWirePointer,
        get: _getUrlWire,
        set: _setUrlWire,
      );

  static Object? _getUrlWire(ProxyRule root) => root.urlWire;

  static ProxyRule _setUrlWire(ProxyRule root, Object? value) =>
      root.copyWith(urlWire: value);

  ZorphyLens<ProxyRule, Object?> get schemeFilterWire =>
      const ZorphyLens<ProxyRule, Object?>(
        path: ProxyRule.schemeFilterWirePointer,
        get: _getSchemeFilterWire,
        set: _setSchemeFilterWire,
      );

  static Object? _getSchemeFilterWire(ProxyRule root) => root.schemeFilterWire;

  static ProxyRule _setSchemeFilterWire(ProxyRule root, Object? value) =>
      root.copyWith(schemeFilterWire: value);
}

/// Typed field descriptors over [ProxyRule] — one
/// `ZorphyField` per payload field, inherited fields
/// included (issue #247).
///
/// Query with the predicate methods, sort with `asc` /
/// `desc`, resolve wire pointers through
/// `ProxyRuleFields.all`.
abstract final class ProxyRuleFields {
  static const ZorphyField<ProxyRule, Object?> urlWire =
      ZorphyField<ProxyRule, Object?>(
        name: 'urlWire',
        jsonKey: 'url',
        pointer: ProxyRule.urlWirePointer,
        wireName: 'url',
        get: _getUrlWire,
        set: _setUrlWire,
      );

  static const ZorphyField<ProxyRule, Object?> schemeFilterWire =
      ZorphyField<ProxyRule, Object?>(
        name: 'schemeFilterWire',
        jsonKey: 'schemeFilter',
        pointer: ProxyRule.schemeFilterWirePointer,
        wireName: 'schemeFilter',
        get: _getSchemeFilterWire,
        set: _setSchemeFilterWire,
      );

  static final List<ZorphyField<ProxyRule, Object?>> all = List.unmodifiable([
    urlWire.asObject,
    schemeFilterWire.asObject,
  ]);

  static Object? _getUrlWire(ProxyRule root) => root.urlWire;

  static ProxyRule _setUrlWire(ProxyRule root, Object? value) =>
      root.copyWith(urlWire: value);

  static Object? _getSchemeFilterWire(ProxyRule root) => root.schemeFilterWire;

  static ProxyRule _setSchemeFilterWire(ProxyRule root, Object? value) =>
      root.copyWith(schemeFilterWire: value);
}
