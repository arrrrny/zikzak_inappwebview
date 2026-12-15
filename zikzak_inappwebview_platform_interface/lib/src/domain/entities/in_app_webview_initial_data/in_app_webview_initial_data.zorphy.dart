// dart format width=80
part of 'in_app_webview_initial_data.dart';

// ignore_for_file: UNNECESSARY_CAST
// ignore_for_file: type=lint
final class _ZorphyCopyWithSentinel {
  const _ZorphyCopyWithSentinel();
}

const Object _sentinel = _ZorphyCopyWithSentinel();
bool _zorphyCopyWithIdentical(Object? a, Object? b) {
  return identical(a, b);
}

final class InAppWebViewInitialData
    implements
        ZorphyValueBase,
        ZorphyBoundedWireEncodable,
        _$InAppWebViewInitialDataRich {
  const InAppWebViewInitialData.fromTrusted({
    required this.data,
    this.mimeType = "text/html",
    this.encoding = "utf8",
    this.baseUrlWire,
    this.historyUrlWire,
  });

  final String data;

  final String mimeType;

  final String encoding;

  final Object? baseUrlWire;

  final Object? historyUrlWire;

  static const InAppWebViewInitialDataLenses lenses =
      InAppWebViewInitialDataLenses();

  static const String dataPointer = '/data';

  static const String mimeTypePointer = '/mimeType';

  static const String encodingPointer = '/encoding';

  static const String baseUrlWirePointer = '/baseUrl';

  static const String historyUrlWirePointer = '/historyUrl';

  InAppWebViewInitialDataCopyWith get copyWith =>
      _InAppWebViewInitialDataCopyWith(this);

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) return true;
    return other is InAppWebViewInitialData &&
        this.data == other.data &&
        this.mimeType == other.mimeType &&
        this.encoding == other.encoding &&
        this.baseUrlWire == other.baseUrlWire &&
        this.historyUrlWire == other.historyUrlWire;
  }

  @override
  int get hashCode =>
      Object.hashAll([data, mimeType, encoding, baseUrlWire, historyUrlWire]);

  @override
  String toString() =>
      'InAppWebViewInitialData(data: ${data}, mimeType: ${mimeType}, encoding: ${encoding}, baseUrlWire: ${baseUrlWire}, historyUrlWire: ${historyUrlWire})';

  WebUri? get baseUrl => _baseUrlFromJson(baseUrlWire);

  WebUri? get historyUrl => _historyUrlFromJson(historyUrlWire);

  static ZorphyBoundaryResult<InAppWebViewInitialData> fromWire(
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
      return BoundaryErr<InAppWebViewInitialData>(
        targetType: 'InAppWebViewInitialData',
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
          'data',
          'mimeType',
          'encoding',
          'baseUrl',
          'historyUrl',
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
    final Object? raw_data = rawMap['data'];
    final String? _data = _boundaryAs<String>(
      raw_data,
      dataPointer,
      violations,
    );
    final Object? raw_mimeType = rawMap['mimeType'];
    String? _mimeType;
    if (rawMap.containsKey('mimeType')) {
      _mimeType = _boundaryAs<String>(
        raw_mimeType,
        mimeTypePointer,
        violations,
      );
    }
    final Object? raw_encoding = rawMap['encoding'];
    String? _encoding;
    if (rawMap.containsKey('encoding')) {
      _encoding = _boundaryAs<String>(
        raw_encoding,
        encodingPointer,
        violations,
      );
    }
    final Object? raw_baseUrlWire = rawMap['baseUrl'];
    Object? _baseUrlWire;
    if (raw_baseUrlWire != null) {
      _baseUrlWire = _boundaryAs<Object>(
        raw_baseUrlWire,
        baseUrlWirePointer,
        violations,
      );
    }
    final Object? raw_historyUrlWire = rawMap['historyUrl'];
    Object? _historyUrlWire;
    if (raw_historyUrlWire != null) {
      _historyUrlWire = _boundaryAs<Object>(
        raw_historyUrlWire,
        historyUrlWirePointer,
        violations,
      );
    }
    if (violations.isNotEmpty) {
      return BoundaryErr<InAppWebViewInitialData>(
        targetType: 'InAppWebViewInitialData',
        violations: violations,
      );
    }
    return BoundaryOk<InAppWebViewInitialData>(
      InAppWebViewInitialData.fromTrusted(
        data: _data!,
        mimeType: rawMap.containsKey('mimeType')
            ? _mimeType!
            : _zorphyDefault_mimeType(),
        encoding: rawMap.containsKey('encoding')
            ? _encoding!
            : _zorphyDefault_encoding(),
        baseUrlWire: _baseUrlWire,
        historyUrlWire: _historyUrlWire,
      ),
    );
  }

  Map<String, Object?> toWire({int depth = 0, int maxDepth = 64}) {
    if (depth > maxDepth) {
      throw StateError(
        'max_depth_exceeded: depth $depth > maxDepth $maxDepth while encoding InAppWebViewInitialData',
      );
    }
    final map = <String, Object?>{};
    map['data'] = this.data;
    map['mimeType'] = this.mimeType;
    map['encoding'] = this.encoding;
    final _baseUrlWire = this.baseUrlWire;
    if (_baseUrlWire != null) {
      map['baseUrl'] = _baseUrlWire;
    }
    final _historyUrlWire = this.historyUrlWire;
    if (_historyUrlWire != null) {
      map['historyUrl'] = _historyUrlWire;
    }
    return map;
  }

  static String _zorphyDefault_mimeType() {
    return "text/html";
  }

  static String _zorphyDefault_encoding() {
    return "utf8";
  }

  static ZorphyBoundaryResult<InAppWebViewInitialData> fromJson(
    Map<String, dynamic> json,
  ) {
    return InAppWebViewInitialData.fromWire(json);
  }

  Map<String, dynamic> toJson() {
    return toWire();
  }

  /// Resolves a JSON Pointer into a [ZorphyLens] over [InAppWebViewInitialData].
  ///
  /// One switch step per segment, so a pointer costs O(depth)
  /// — no regex, no mirrors, no reflective lookup.
  ///
  /// A pointer this node does not carry answers `null`.
  static ZorphyLens<InAppWebViewInitialData, Object?>? resolvePath(
    String pointer,
  ) {
    return switch (pointer) {
      dataPointer => ZorphyLens<InAppWebViewInitialData, Object?>(
        path: dataPointer,
        get: (root) => root.data,
        set: (root, value) => root.copyWith(data: value as String),
      ),
      mimeTypePointer => ZorphyLens<InAppWebViewInitialData, Object?>(
        path: mimeTypePointer,
        get: (root) => root.mimeType,
        set: (root, value) => root.copyWith(mimeType: value as String),
      ),
      encodingPointer => ZorphyLens<InAppWebViewInitialData, Object?>(
        path: encodingPointer,
        get: (root) => root.encoding,
        set: (root, value) => root.copyWith(encoding: value as String),
      ),
      baseUrlWirePointer => ZorphyLens<InAppWebViewInitialData, Object?>(
        path: baseUrlWirePointer,
        get: (root) => root.baseUrlWire,
        set: (root, value) => root.copyWith(baseUrlWire: value as Object?),
      ),
      historyUrlWirePointer => ZorphyLens<InAppWebViewInitialData, Object?>(
        path: historyUrlWirePointer,
        get: (root) => root.historyUrlWire,
        set: (root, value) => root.copyWith(historyUrlWire: value as Object?),
      ),
      _ => null,
    };
  }
}

abstract interface class InAppWebViewInitialDataCopyWith {
  InAppWebViewInitialData call({
    String? data,
    String? mimeType,
    String? encoding,
    Object? baseUrlWire,
    Object? historyUrlWire,
  });
}

final class _InAppWebViewInitialDataCopyWith
    implements InAppWebViewInitialDataCopyWith {
  const _InAppWebViewInitialDataCopyWith(this._value);

  final InAppWebViewInitialData _value;

  @override
  InAppWebViewInitialData call({
    Object? data,
    Object? mimeType,
    Object? encoding,
    Object? baseUrlWire = _sentinel,
    Object? historyUrlWire = _sentinel,
  }) {
    _value;
    return InAppWebViewInitialData.fromTrusted(
      data: data == null ? _value.data : data as String,
      mimeType: mimeType == null ? _value.mimeType : mimeType as String,
      encoding: encoding == null ? _value.encoding : encoding as String,
      baseUrlWire: _zorphyCopyWithIdentical(baseUrlWire, _sentinel)
          ? _value.baseUrlWire
          : baseUrlWire as Object?,
      historyUrlWire: _zorphyCopyWithIdentical(historyUrlWire, _sentinel)
          ? _value.historyUrlWire
          : historyUrlWire as Object?,
    );
  }
}

class InAppWebViewInitialDataMockData {
  InAppWebViewInitialDataMockData._();

  static InAppWebViewInitialData single({int seed = 0, int depth = 0}) {
    return InAppWebViewInitialData.fromTrusted(
      data: 'data-${seed}',
      mimeType: 'mimetype-${seed}',
      encoding: 'encoding-${seed}',
    );
  }

  static InAppWebViewInitialData? maybeSingle({int seed = 0, int depth = 0}) {
    try {
      return single(seed: seed, depth: depth);
    } on UnsupportedError {
      return null;
    }
  }

  static List<InAppWebViewInitialData> list({int count = 10}) {
    return List<InAppWebViewInitialData>.generate(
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

/// Typed lenses over [InAppWebViewInitialData] — one per writable field.
///
/// Compose with `then` to reach a nested value:
/// `InAppWebViewInitialData.lenses.<field>.then(<Nested>.lenses.<leaf>)`.
final class InAppWebViewInitialDataLenses {
  const InAppWebViewInitialDataLenses();

  ZorphyLens<InAppWebViewInitialData, String> get data =>
      const ZorphyLens<InAppWebViewInitialData, String>(
        path: InAppWebViewInitialData.dataPointer,
        get: _getData,
        set: _setData,
      );

  static String _getData(InAppWebViewInitialData root) => root.data;

  static InAppWebViewInitialData _setData(
    InAppWebViewInitialData root,
    String value,
  ) => root.copyWith(data: value);

  ZorphyLens<InAppWebViewInitialData, String> get mimeType =>
      const ZorphyLens<InAppWebViewInitialData, String>(
        path: InAppWebViewInitialData.mimeTypePointer,
        get: _getMimeType,
        set: _setMimeType,
      );

  static String _getMimeType(InAppWebViewInitialData root) => root.mimeType;

  static InAppWebViewInitialData _setMimeType(
    InAppWebViewInitialData root,
    String value,
  ) => root.copyWith(mimeType: value);

  ZorphyLens<InAppWebViewInitialData, String> get encoding =>
      const ZorphyLens<InAppWebViewInitialData, String>(
        path: InAppWebViewInitialData.encodingPointer,
        get: _getEncoding,
        set: _setEncoding,
      );

  static String _getEncoding(InAppWebViewInitialData root) => root.encoding;

  static InAppWebViewInitialData _setEncoding(
    InAppWebViewInitialData root,
    String value,
  ) => root.copyWith(encoding: value);

  ZorphyLens<InAppWebViewInitialData, Object?> get baseUrlWire =>
      const ZorphyLens<InAppWebViewInitialData, Object?>(
        path: InAppWebViewInitialData.baseUrlWirePointer,
        get: _getBaseUrlWire,
        set: _setBaseUrlWire,
      );

  static Object? _getBaseUrlWire(InAppWebViewInitialData root) =>
      root.baseUrlWire;

  static InAppWebViewInitialData _setBaseUrlWire(
    InAppWebViewInitialData root,
    Object? value,
  ) => root.copyWith(baseUrlWire: value);

  ZorphyLens<InAppWebViewInitialData, Object?> get historyUrlWire =>
      const ZorphyLens<InAppWebViewInitialData, Object?>(
        path: InAppWebViewInitialData.historyUrlWirePointer,
        get: _getHistoryUrlWire,
        set: _setHistoryUrlWire,
      );

  static Object? _getHistoryUrlWire(InAppWebViewInitialData root) =>
      root.historyUrlWire;

  static InAppWebViewInitialData _setHistoryUrlWire(
    InAppWebViewInitialData root,
    Object? value,
  ) => root.copyWith(historyUrlWire: value);
}

/// Typed field descriptors over [InAppWebViewInitialData] — one
/// `ZorphyField` per payload field, inherited fields
/// included (issue #247).
///
/// Query with the predicate methods, sort with `asc` /
/// `desc`, resolve wire pointers through
/// `InAppWebViewInitialDataFields.all`.
abstract final class InAppWebViewInitialDataFields {
  static const ZorphyField<InAppWebViewInitialData, String> data =
      ZorphyField<InAppWebViewInitialData, String>(
        name: 'data',
        jsonKey: 'data',
        pointer: InAppWebViewInitialData.dataPointer,
        get: _getData,
        set: _setData,
      );

  static const ZorphyField<InAppWebViewInitialData, String> mimeType =
      ZorphyField<InAppWebViewInitialData, String>(
        name: 'mimeType',
        jsonKey: 'mimeType',
        pointer: InAppWebViewInitialData.mimeTypePointer,
        get: _getMimeType,
        set: _setMimeType,
      );

  static const ZorphyField<InAppWebViewInitialData, String> encoding =
      ZorphyField<InAppWebViewInitialData, String>(
        name: 'encoding',
        jsonKey: 'encoding',
        pointer: InAppWebViewInitialData.encodingPointer,
        get: _getEncoding,
        set: _setEncoding,
      );

  static const ZorphyField<InAppWebViewInitialData, Object?> baseUrlWire =
      ZorphyField<InAppWebViewInitialData, Object?>(
        name: 'baseUrlWire',
        jsonKey: 'baseUrl',
        pointer: InAppWebViewInitialData.baseUrlWirePointer,
        wireName: 'baseUrl',
        get: _getBaseUrlWire,
        set: _setBaseUrlWire,
      );

  static const ZorphyField<InAppWebViewInitialData, Object?> historyUrlWire =
      ZorphyField<InAppWebViewInitialData, Object?>(
        name: 'historyUrlWire',
        jsonKey: 'historyUrl',
        pointer: InAppWebViewInitialData.historyUrlWirePointer,
        wireName: 'historyUrl',
        get: _getHistoryUrlWire,
        set: _setHistoryUrlWire,
      );

  static final List<ZorphyField<InAppWebViewInitialData, Object?>> all =
      List.unmodifiable([
        data.asObject,
        mimeType.asObject,
        encoding.asObject,
        baseUrlWire.asObject,
        historyUrlWire.asObject,
      ]);

  static String _getData(InAppWebViewInitialData root) => root.data;

  static InAppWebViewInitialData _setData(
    InAppWebViewInitialData root,
    String value,
  ) => root.copyWith(data: value);

  static String _getMimeType(InAppWebViewInitialData root) => root.mimeType;

  static InAppWebViewInitialData _setMimeType(
    InAppWebViewInitialData root,
    String value,
  ) => root.copyWith(mimeType: value);

  static String _getEncoding(InAppWebViewInitialData root) => root.encoding;

  static InAppWebViewInitialData _setEncoding(
    InAppWebViewInitialData root,
    String value,
  ) => root.copyWith(encoding: value);

  static Object? _getBaseUrlWire(InAppWebViewInitialData root) =>
      root.baseUrlWire;

  static InAppWebViewInitialData _setBaseUrlWire(
    InAppWebViewInitialData root,
    Object? value,
  ) => root.copyWith(baseUrlWire: value);

  static Object? _getHistoryUrlWire(InAppWebViewInitialData root) =>
      root.historyUrlWire;

  static InAppWebViewInitialData _setHistoryUrlWire(
    InAppWebViewInitialData root,
    Object? value,
  ) => root.copyWith(historyUrlWire: value);
}
