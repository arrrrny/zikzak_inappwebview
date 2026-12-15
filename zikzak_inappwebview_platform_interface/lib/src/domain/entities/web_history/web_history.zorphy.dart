// dart format width=80
part of 'web_history.dart';

// ignore_for_file: UNNECESSARY_CAST
// ignore_for_file: type=lint
final class _ZorphyCopyWithSentinel {
  const _ZorphyCopyWithSentinel();
}

const Object _sentinel = _ZorphyCopyWithSentinel();
bool _zorphyCopyWithIdentical(Object? a, Object? b) {
  return identical(a, b);
}

final class WebHistory implements ZorphyValueBase, ZorphyBoundedWireEncodable {
  WebHistory.fromTrusted({List<WebHistoryItem>? list, this.currentIndex})
    : list = list == null ? null : List<WebHistoryItem>.unmodifiable(list);

  final List<WebHistoryItem>? list;

  final int? currentIndex;

  static const WebHistoryLenses lenses = WebHistoryLenses();

  static const String listPointer = '/list';

  static const String currentIndexPointer = '/currentIndex';

  WebHistoryCopyWith get copyWith => _WebHistoryCopyWith(this);

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) return true;
    return other is WebHistory &&
        ZorphyCollections.equals(this.list, other.list) &&
        this.currentIndex == other.currentIndex;
  }

  @override
  int get hashCode =>
      Object.hashAll([ZorphyCollections.hash(list), currentIndex]);

  @override
  String toString() =>
      'WebHistory(list: ${list}, currentIndex: ${currentIndex})';

  static ZorphyBoundaryResult<WebHistory> fromWire(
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
      return BoundaryErr<WebHistory>(
        targetType: 'WebHistory',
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
        if (!<String>{'list', 'currentIndex'}.contains(key)) {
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
    final Object? raw_list = rawMap['list'];
    List<WebHistoryItem>? _list;
    if (raw_list != null) {
      final list_list = _boundaryList(raw_list, listPointer, violations);
      if (list_list != null) {
        final decoded_list = <WebHistoryItem>[];
        for (var i = 0; i < list_list.length; i++) {
          final path_list = listPointer + '[$i]';
          final element_list = _boundaryObject(
            list_list[i],
            path_list,
            violations,
          );
          if (element_list != null) {
            WebHistoryItem.fromWire(
              element_list,
              mode: mode,
              depth: depth + 1,
              maxDepth: maxDepth,
            ).fold(
              (value) => decoded_list.add(value),
              (error) => violations.addAll(
                _boundaryPrefix(error.violations, path_list),
              ),
            );
          }
        }
        _list = decoded_list;
      }
    }
    final Object? raw_currentIndex = rawMap['currentIndex'];
    int? _currentIndex;
    if (raw_currentIndex != null) {
      _currentIndex = _boundaryAs<int>(
        raw_currentIndex,
        currentIndexPointer,
        violations,
      );
    }
    if (violations.isNotEmpty) {
      return BoundaryErr<WebHistory>(
        targetType: 'WebHistory',
        violations: violations,
      );
    }
    return BoundaryOk<WebHistory>(
      WebHistory.fromTrusted(list: _list, currentIndex: _currentIndex),
    );
  }

  Map<String, Object?> toWire({int depth = 0, int maxDepth = 64}) {
    if (depth > maxDepth) {
      throw StateError(
        'max_depth_exceeded: depth $depth > maxDepth $maxDepth while encoding WebHistory',
      );
    }
    final map = <String, Object?>{};
    final _list = this.list;
    if (_list != null) {
      map['list'] = _list
          .map((e) => e.toWire(depth: depth + 1, maxDepth: maxDepth))
          .toList();
    }
    final _currentIndex = this.currentIndex;
    if (_currentIndex != null) {
      map['currentIndex'] = _currentIndex;
    }
    return map;
  }

  static ZorphyBoundaryResult<WebHistory> fromJson(Map<String, dynamic> json) {
    return WebHistory.fromWire(json);
  }

  Map<String, dynamic> toJson() {
    return toWire();
  }

  /// Resolves a JSON Pointer into a [ZorphyLens] over [WebHistory].
  ///
  /// One switch step per segment, so a pointer costs O(depth)
  /// — no regex, no mirrors, no reflective lookup.
  ///
  /// A pointer this node does not carry answers `null`.
  static ZorphyLens<WebHistory, Object?>? resolvePath(String pointer) {
    return switch (pointer) {
      listPointer => ZorphyLens<WebHistory, Object?>(
        path: listPointer,
        get: (root) => root.list,
        set: (root, value) =>
            root.copyWith(list: value as List<WebHistoryItem>?),
      ),
      currentIndexPointer => ZorphyLens<WebHistory, Object?>(
        path: currentIndexPointer,
        get: (root) => root.currentIndex,
        set: (root, value) => root.copyWith(currentIndex: value as int?),
      ),
      _ => null,
    };
  }
}

abstract interface class WebHistoryCopyWith {
  WebHistory call({List<WebHistoryItem>? list, int? currentIndex});
}

final class _WebHistoryCopyWith implements WebHistoryCopyWith {
  const _WebHistoryCopyWith(this._value);

  final WebHistory _value;

  @override
  WebHistory call({
    Object? list = _sentinel,
    Object? currentIndex = _sentinel,
  }) {
    _value;
    return WebHistory.fromTrusted(
      list: _zorphyCopyWithIdentical(list, _sentinel)
          ? _value.list
          : list as List<WebHistoryItem>?,
      currentIndex: _zorphyCopyWithIdentical(currentIndex, _sentinel)
          ? _value.currentIndex
          : currentIndex as int?,
    );
  }
}

class WebHistoryMockData {
  WebHistoryMockData._();

  static WebHistory single({int seed = 0, int depth = 0}) {
    if (depth > 8) {
      throw UnsupportedError(
        'WebHistoryMockData cannot seed a cyclic contract graph: the nested chain is deeper than 8 levels',
      );
    }
    return WebHistory.fromTrusted(
      list: [?WebHistoryItemMockData.maybeSingle(seed: seed, depth: depth + 1)],
      currentIndex: seed % 97 + 785,
    );
  }

  static WebHistory? maybeSingle({int seed = 0, int depth = 0}) {
    try {
      return single(seed: seed, depth: depth);
    } on UnsupportedError {
      return null;
    }
  }

  static List<WebHistory> list({int count = 10}) {
    return List<WebHistory>.generate(count, (index) => single(seed: index));
  }
}

String _boundaryDescribe(Object? value) {
  if (value == null) return 'null';
  final text = value.toString();
  final clipped = text.length > 60 ? '${text.substring(0, 60)}…' : text;
  return '${value.runtimeType} ("$clipped")';
}

List<FieldViolation> _boundaryPrefix(
  List<FieldViolation> violations,
  String path,
) {
  return violations
      .map(
        (violation) => FieldViolation(
          path: path + violation.path,
          expected: violation.expected,
          actual: violation.actual,
          code: violation.code,
        ),
      )
      .toList();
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

Map<String, Object?>? _boundaryObject(
  Object? value,
  String path,
  List<FieldViolation> violations,
) {
  if (value is Map<String, Object?>) return value;
  violations.add(
    FieldViolation(
      path: path,
      expected: 'Map<String, Object?>',
      actual: _boundaryDescribe(value),
    ),
  );
  return null;
}

List<Object?>? _boundaryList(
  Object? value,
  String path,
  List<FieldViolation> violations,
) {
  if (value is List<Object?>) return value;
  if (value is List) return List<Object?>.of(value);
  violations.add(
    FieldViolation(
      path: path,
      expected: 'List<Object?>',
      actual: _boundaryDescribe(value),
    ),
  );
  return null;
}

/// Typed lenses over [WebHistory] — one per writable field.
///
/// Compose with `then` to reach a nested value:
/// `WebHistory.lenses.<field>.then(<Nested>.lenses.<leaf>)`.
final class WebHistoryLenses {
  const WebHistoryLenses();

  ZorphyLens<WebHistory, List<WebHistoryItem>?> get list =>
      const ZorphyLens<WebHistory, List<WebHistoryItem>?>(
        path: WebHistory.listPointer,
        get: _getList,
        set: _setList,
      );

  static List<WebHistoryItem>? _getList(WebHistory root) => root.list;

  static WebHistory _setList(WebHistory root, List<WebHistoryItem>? value) =>
      root.copyWith(list: value);

  ZorphyLens<WebHistory, int?> get currentIndex =>
      const ZorphyLens<WebHistory, int?>(
        path: WebHistory.currentIndexPointer,
        get: _getCurrentIndex,
        set: _setCurrentIndex,
      );

  static int? _getCurrentIndex(WebHistory root) => root.currentIndex;

  static WebHistory _setCurrentIndex(WebHistory root, int? value) =>
      root.copyWith(currentIndex: value);
}

/// Typed field descriptors over [WebHistory] — one
/// `ZorphyField` per payload field, inherited fields
/// included (issue #247).
///
/// Query with the predicate methods, sort with `asc` /
/// `desc`, resolve wire pointers through
/// `WebHistoryFields.all`.
abstract final class WebHistoryFields {
  static const ZorphyField<WebHistory, List<WebHistoryItem>?> list =
      ZorphyField<WebHistory, List<WebHistoryItem>?>(
        name: 'list',
        jsonKey: 'list',
        pointer: WebHistory.listPointer,
        get: _getList,
        set: _setList,
      );

  static const ZorphyField<WebHistory, int?> currentIndex =
      ZorphyField<WebHistory, int?>(
        name: 'currentIndex',
        jsonKey: 'currentIndex',
        pointer: WebHistory.currentIndexPointer,
        get: _getCurrentIndex,
        set: _setCurrentIndex,
      );

  static final List<ZorphyField<WebHistory, Object?>> all = List.unmodifiable([
    list.asObject,
    currentIndex.asObject,
  ]);

  static List<WebHistoryItem>? _getList(WebHistory root) => root.list;

  static WebHistory _setList(WebHistory root, List<WebHistoryItem>? value) =>
      root.copyWith(list: value);

  static int? _getCurrentIndex(WebHistory root) => root.currentIndex;

  static WebHistory _setCurrentIndex(WebHistory root, int? value) =>
      root.copyWith(currentIndex: value);
}
