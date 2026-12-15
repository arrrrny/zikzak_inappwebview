// dart format width=80
part of 'safe_browsing_response.dart';

// ignore_for_file: UNNECESSARY_CAST
// ignore_for_file: type=lint
final class _ZorphyCopyWithSentinel {
  const _ZorphyCopyWithSentinel();
}

const Object _sentinel = _ZorphyCopyWithSentinel();
bool _zorphyCopyWithIdentical(Object? a, Object? b) {
  return identical(a, b);
}

final class SafeBrowsingResponse
    implements
        ZorphyValueBase,
        ZorphyBoundedWireEncodable,
        _$SafeBrowsingResponseRich {
  const SafeBrowsingResponse.fromTrusted({this.report = true, this.actionWire});

  final bool? report;

  final Object? actionWire;

  static const SafeBrowsingResponseLenses lenses = SafeBrowsingResponseLenses();

  static const String reportPointer = '/report';

  static const String actionWirePointer = '/action';

  SafeBrowsingResponseCopyWith get copyWith =>
      _SafeBrowsingResponseCopyWith(this);

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) return true;
    return other is SafeBrowsingResponse &&
        this.report == other.report &&
        this.actionWire == other.actionWire;
  }

  @override
  int get hashCode => Object.hashAll([report, actionWire]);

  @override
  String toString() =>
      'SafeBrowsingResponse(report: ${report}, actionWire: ${actionWire})';

  SafeBrowsingResponseAction? get action => actionWire == null
      ? SafeBrowsingResponseAction.SHOW_INTERSTITIAL
      : _actionFromJson(actionWire);

  static ZorphyBoundaryResult<SafeBrowsingResponse> fromWire(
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
      return BoundaryErr<SafeBrowsingResponse>(
        targetType: 'SafeBrowsingResponse',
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
        if (!<String>{'report', 'action'}.contains(key)) {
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
    final Object? raw_report = rawMap['report'];
    bool? _report;
    if (raw_report != null) {
      _report = _boundaryAs<bool>(raw_report, reportPointer, violations);
    }
    final Object? raw_actionWire = rawMap['action'];
    Object? _actionWire;
    if (raw_actionWire != null) {
      _actionWire = _boundaryAs<Object>(
        raw_actionWire,
        actionWirePointer,
        violations,
      );
    }
    if (violations.isNotEmpty) {
      return BoundaryErr<SafeBrowsingResponse>(
        targetType: 'SafeBrowsingResponse',
        violations: violations,
      );
    }
    return BoundaryOk<SafeBrowsingResponse>(
      SafeBrowsingResponse.fromTrusted(
        report: rawMap.containsKey('report')
            ? _report
            : _zorphyDefault_report(),
        actionWire: _actionWire,
      ),
    );
  }

  Map<String, Object?> toWire({int depth = 0, int maxDepth = 64}) {
    if (depth > maxDepth) {
      throw StateError(
        'max_depth_exceeded: depth $depth > maxDepth $maxDepth while encoding SafeBrowsingResponse',
      );
    }
    final map = <String, Object?>{};
    final _report = this.report;
    map['report'] = _report == null ? null : _report;
    final _actionWire = this.actionWire;
    if (_actionWire != null) {
      map['action'] = _actionWire;
    }
    return map;
  }

  static bool? _zorphyDefault_report() {
    return true;
  }

  static ZorphyBoundaryResult<SafeBrowsingResponse> fromJson(
    Map<String, dynamic> json,
  ) {
    return SafeBrowsingResponse.fromWire(json);
  }

  Map<String, dynamic> toJson() {
    return toWire();
  }

  /// Resolves a JSON Pointer into a [ZorphyLens] over [SafeBrowsingResponse].
  ///
  /// One switch step per segment, so a pointer costs O(depth)
  /// — no regex, no mirrors, no reflective lookup.
  ///
  /// A pointer this node does not carry answers `null`.
  static ZorphyLens<SafeBrowsingResponse, Object?>? resolvePath(
    String pointer,
  ) {
    return switch (pointer) {
      reportPointer => ZorphyLens<SafeBrowsingResponse, Object?>(
        path: reportPointer,
        get: (root) => root.report,
        set: (root, value) => root.copyWith(report: value as bool?),
      ),
      actionWirePointer => ZorphyLens<SafeBrowsingResponse, Object?>(
        path: actionWirePointer,
        get: (root) => root.actionWire,
        set: (root, value) => root.copyWith(actionWire: value as Object?),
      ),
      _ => null,
    };
  }
}

abstract interface class SafeBrowsingResponseCopyWith {
  SafeBrowsingResponse call({bool? report, Object? actionWire});
}

final class _SafeBrowsingResponseCopyWith
    implements SafeBrowsingResponseCopyWith {
  const _SafeBrowsingResponseCopyWith(this._value);

  final SafeBrowsingResponse _value;

  @override
  SafeBrowsingResponse call({
    Object? report = _sentinel,
    Object? actionWire = _sentinel,
  }) {
    _value;
    return SafeBrowsingResponse.fromTrusted(
      report: _zorphyCopyWithIdentical(report, _sentinel)
          ? _value.report
          : report as bool?,
      actionWire: _zorphyCopyWithIdentical(actionWire, _sentinel)
          ? _value.actionWire
          : actionWire as Object?,
    );
  }
}

class SafeBrowsingResponseMockData {
  SafeBrowsingResponseMockData._();

  static SafeBrowsingResponse single({int seed = 0, int depth = 0}) {
    return SafeBrowsingResponse.fromTrusted(report: seed.isEven);
  }

  static SafeBrowsingResponse? maybeSingle({int seed = 0, int depth = 0}) {
    try {
      return single(seed: seed, depth: depth);
    } on UnsupportedError {
      return null;
    }
  }

  static List<SafeBrowsingResponse> list({int count = 10}) {
    return List<SafeBrowsingResponse>.generate(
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

/// Typed lenses over [SafeBrowsingResponse] — one per writable field.
///
/// Compose with `then` to reach a nested value:
/// `SafeBrowsingResponse.lenses.<field>.then(<Nested>.lenses.<leaf>)`.
final class SafeBrowsingResponseLenses {
  const SafeBrowsingResponseLenses();

  ZorphyLens<SafeBrowsingResponse, bool?> get report =>
      const ZorphyLens<SafeBrowsingResponse, bool?>(
        path: SafeBrowsingResponse.reportPointer,
        get: _getReport,
        set: _setReport,
      );

  static bool? _getReport(SafeBrowsingResponse root) => root.report;

  static SafeBrowsingResponse _setReport(
    SafeBrowsingResponse root,
    bool? value,
  ) => root.copyWith(report: value);

  ZorphyLens<SafeBrowsingResponse, Object?> get actionWire =>
      const ZorphyLens<SafeBrowsingResponse, Object?>(
        path: SafeBrowsingResponse.actionWirePointer,
        get: _getActionWire,
        set: _setActionWire,
      );

  static Object? _getActionWire(SafeBrowsingResponse root) => root.actionWire;

  static SafeBrowsingResponse _setActionWire(
    SafeBrowsingResponse root,
    Object? value,
  ) => root.copyWith(actionWire: value);
}

/// Typed field descriptors over [SafeBrowsingResponse] — one
/// `ZorphyField` per payload field, inherited fields
/// included (issue #247).
///
/// Query with the predicate methods, sort with `asc` /
/// `desc`, resolve wire pointers through
/// `SafeBrowsingResponseFields.all`.
abstract final class SafeBrowsingResponseFields {
  static const ZorphyField<SafeBrowsingResponse, bool?> report =
      ZorphyField<SafeBrowsingResponse, bool?>(
        name: 'report',
        jsonKey: 'report',
        pointer: SafeBrowsingResponse.reportPointer,
        get: _getReport,
        set: _setReport,
      );

  static const ZorphyField<SafeBrowsingResponse, Object?> actionWire =
      ZorphyField<SafeBrowsingResponse, Object?>(
        name: 'actionWire',
        jsonKey: 'action',
        pointer: SafeBrowsingResponse.actionWirePointer,
        wireName: 'action',
        get: _getActionWire,
        set: _setActionWire,
      );

  static final List<ZorphyField<SafeBrowsingResponse, Object?>> all =
      List.unmodifiable([report.asObject, actionWire.asObject]);

  static bool? _getReport(SafeBrowsingResponse root) => root.report;

  static SafeBrowsingResponse _setReport(
    SafeBrowsingResponse root,
    bool? value,
  ) => root.copyWith(report: value);

  static Object? _getActionWire(SafeBrowsingResponse root) => root.actionWire;

  static SafeBrowsingResponse _setActionWire(
    SafeBrowsingResponse root,
    Object? value,
  ) => root.copyWith(actionWire: value);
}
