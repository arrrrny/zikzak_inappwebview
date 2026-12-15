// dart format width=80
part of 'find_session.dart';

// ignore_for_file: UNNECESSARY_CAST
// ignore_for_file: type=lint
final class FindSession implements ZorphyValueBase, ZorphyBoundedWireEncodable {
  const FindSession.fromTrusted({
    required this.resultCount,
    required this.highlightedResultIndex,
    required this.searchResultDisplayStyle,
  });

  final int resultCount;

  final int highlightedResultIndex;

  final SearchResultDisplayStyle searchResultDisplayStyle;

  static const FindSessionLenses lenses = FindSessionLenses();

  static const String resultCountPointer = '/resultCount';

  static const String highlightedResultIndexPointer = '/highlightedResultIndex';

  static const String searchResultDisplayStylePointer =
      '/searchResultDisplayStyle';

  FindSessionCopyWith get copyWith => _FindSessionCopyWith(this);

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) return true;
    return other is FindSession &&
        this.resultCount == other.resultCount &&
        this.highlightedResultIndex == other.highlightedResultIndex &&
        this.searchResultDisplayStyle == other.searchResultDisplayStyle;
  }

  @override
  int get hashCode => Object.hashAll([
    resultCount,
    highlightedResultIndex,
    searchResultDisplayStyle,
  ]);

  @override
  String toString() =>
      'FindSession(resultCount: ${resultCount}, highlightedResultIndex: ${highlightedResultIndex}, searchResultDisplayStyle: ${searchResultDisplayStyle})';

  static ZorphyBoundaryResult<FindSession> fromWire(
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
      return BoundaryErr<FindSession>(
        targetType: 'FindSession',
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
          'resultCount',
          'highlightedResultIndex',
          'searchResultDisplayStyle',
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
    final Object? raw_resultCount = rawMap['resultCount'];
    final int? _resultCount = _boundaryAs<int>(
      raw_resultCount,
      resultCountPointer,
      violations,
    );
    final Object? raw_highlightedResultIndex = rawMap['highlightedResultIndex'];
    final int? _highlightedResultIndex = _boundaryAs<int>(
      raw_highlightedResultIndex,
      highlightedResultIndexPointer,
      violations,
    );
    final Object? raw_searchResultDisplayStyle =
        rawMap['searchResultDisplayStyle'];
    final SearchResultDisplayStyle? _searchResultDisplayStyle =
        ZorphyPatchWire.enumByName<SearchResultDisplayStyle>(
          SearchResultDisplayStyle.values,
          raw_searchResultDisplayStyle,
          searchResultDisplayStylePointer,
          violations,
        );
    if (violations.isNotEmpty) {
      return BoundaryErr<FindSession>(
        targetType: 'FindSession',
        violations: violations,
      );
    }
    return BoundaryOk<FindSession>(
      FindSession.fromTrusted(
        resultCount: _resultCount!,
        highlightedResultIndex: _highlightedResultIndex!,
        searchResultDisplayStyle: _searchResultDisplayStyle!,
      ),
    );
  }

  Map<String, Object?> toWire({int depth = 0, int maxDepth = 64}) {
    if (depth > maxDepth) {
      throw StateError(
        'max_depth_exceeded: depth $depth > maxDepth $maxDepth while encoding FindSession',
      );
    }
    final map = <String, Object?>{};
    map['resultCount'] = this.resultCount;
    map['highlightedResultIndex'] = this.highlightedResultIndex;
    map['searchResultDisplayStyle'] = this.searchResultDisplayStyle.name;
    return map;
  }

  static ZorphyBoundaryResult<FindSession> fromJson(Map<String, dynamic> json) {
    return FindSession.fromWire(json);
  }

  Map<String, dynamic> toJson() {
    return toWire();
  }

  /// Resolves a JSON Pointer into a [ZorphyLens] over [FindSession].
  ///
  /// One switch step per segment, so a pointer costs O(depth)
  /// — no regex, no mirrors, no reflective lookup.
  ///
  /// A pointer this node does not carry answers `null`.
  static ZorphyLens<FindSession, Object?>? resolvePath(String pointer) {
    return switch (pointer) {
      resultCountPointer => ZorphyLens<FindSession, Object?>(
        path: resultCountPointer,
        get: (root) => root.resultCount,
        set: (root, value) => root.copyWith(resultCount: value as int),
      ),
      highlightedResultIndexPointer => ZorphyLens<FindSession, Object?>(
        path: highlightedResultIndexPointer,
        get: (root) => root.highlightedResultIndex,
        set: (root, value) =>
            root.copyWith(highlightedResultIndex: value as int),
      ),
      searchResultDisplayStylePointer => ZorphyLens<FindSession, Object?>(
        path: searchResultDisplayStylePointer,
        get: (root) => root.searchResultDisplayStyle,
        set: (root, value) => root.copyWith(
          searchResultDisplayStyle: value as SearchResultDisplayStyle,
        ),
      ),
      _ => null,
    };
  }
}

abstract interface class FindSessionCopyWith {
  FindSession call({
    int? resultCount,
    int? highlightedResultIndex,
    SearchResultDisplayStyle? searchResultDisplayStyle,
  });
}

final class _FindSessionCopyWith implements FindSessionCopyWith {
  const _FindSessionCopyWith(this._value);

  final FindSession _value;

  @override
  FindSession call({
    Object? resultCount,
    Object? highlightedResultIndex,
    Object? searchResultDisplayStyle,
  }) {
    _value;
    return FindSession.fromTrusted(
      resultCount: resultCount == null
          ? _value.resultCount
          : resultCount as int,
      highlightedResultIndex: highlightedResultIndex == null
          ? _value.highlightedResultIndex
          : highlightedResultIndex as int,
      searchResultDisplayStyle: searchResultDisplayStyle == null
          ? _value.searchResultDisplayStyle
          : searchResultDisplayStyle as SearchResultDisplayStyle,
    );
  }
}

class FindSessionMockData {
  FindSessionMockData._();

  static FindSession single({int seed = 0, int depth = 0}) {
    return FindSession.fromTrusted(
      resultCount: seed % 97 + 522,
      highlightedResultIndex: seed % 97 + 666,
      searchResultDisplayStyle: SearchResultDisplayStyle
          .values[seed % SearchResultDisplayStyle.values.length],
    );
  }

  static FindSession? maybeSingle({int seed = 0, int depth = 0}) {
    try {
      return single(seed: seed, depth: depth);
    } on UnsupportedError {
      return null;
    }
  }

  static List<FindSession> list({int count = 10}) {
    return List<FindSession>.generate(count, (index) => single(seed: index));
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

/// Typed lenses over [FindSession] — one per writable field.
///
/// Compose with `then` to reach a nested value:
/// `FindSession.lenses.<field>.then(<Nested>.lenses.<leaf>)`.
final class FindSessionLenses {
  const FindSessionLenses();

  ZorphyLens<FindSession, int> get resultCount =>
      const ZorphyLens<FindSession, int>(
        path: FindSession.resultCountPointer,
        get: _getResultCount,
        set: _setResultCount,
      );

  static int _getResultCount(FindSession root) => root.resultCount;

  static FindSession _setResultCount(FindSession root, int value) =>
      root.copyWith(resultCount: value);

  ZorphyLens<FindSession, int> get highlightedResultIndex =>
      const ZorphyLens<FindSession, int>(
        path: FindSession.highlightedResultIndexPointer,
        get: _getHighlightedResultIndex,
        set: _setHighlightedResultIndex,
      );

  static int _getHighlightedResultIndex(FindSession root) =>
      root.highlightedResultIndex;

  static FindSession _setHighlightedResultIndex(FindSession root, int value) =>
      root.copyWith(highlightedResultIndex: value);

  ZorphyLens<FindSession, SearchResultDisplayStyle>
  get searchResultDisplayStyle =>
      const ZorphyLens<FindSession, SearchResultDisplayStyle>(
        path: FindSession.searchResultDisplayStylePointer,
        get: _getSearchResultDisplayStyle,
        set: _setSearchResultDisplayStyle,
      );

  static SearchResultDisplayStyle _getSearchResultDisplayStyle(
    FindSession root,
  ) => root.searchResultDisplayStyle;

  static FindSession _setSearchResultDisplayStyle(
    FindSession root,
    SearchResultDisplayStyle value,
  ) => root.copyWith(searchResultDisplayStyle: value);
}

/// Typed field descriptors over [FindSession] — one
/// `ZorphyField` per payload field, inherited fields
/// included (issue #247).
///
/// Query with the predicate methods, sort with `asc` /
/// `desc`, resolve wire pointers through
/// `FindSessionFields.all`.
abstract final class FindSessionFields {
  static const ZorphyField<FindSession, int> resultCount =
      ZorphyField<FindSession, int>(
        name: 'resultCount',
        jsonKey: 'resultCount',
        pointer: FindSession.resultCountPointer,
        get: _getResultCount,
        set: _setResultCount,
      );

  static const ZorphyField<FindSession, int> highlightedResultIndex =
      ZorphyField<FindSession, int>(
        name: 'highlightedResultIndex',
        jsonKey: 'highlightedResultIndex',
        pointer: FindSession.highlightedResultIndexPointer,
        get: _getHighlightedResultIndex,
        set: _setHighlightedResultIndex,
      );

  static const ZorphyField<FindSession, SearchResultDisplayStyle>
  searchResultDisplayStyle = ZorphyField<FindSession, SearchResultDisplayStyle>(
    name: 'searchResultDisplayStyle',
    jsonKey: 'searchResultDisplayStyle',
    pointer: FindSession.searchResultDisplayStylePointer,
    get: _getSearchResultDisplayStyle,
    set: _setSearchResultDisplayStyle,
  );

  static final List<ZorphyField<FindSession, Object?>> all = List.unmodifiable([
    resultCount.asObject,
    highlightedResultIndex.asObject,
    searchResultDisplayStyle.asObject,
  ]);

  static int _getResultCount(FindSession root) => root.resultCount;

  static FindSession _setResultCount(FindSession root, int value) =>
      root.copyWith(resultCount: value);

  static int _getHighlightedResultIndex(FindSession root) =>
      root.highlightedResultIndex;

  static FindSession _setHighlightedResultIndex(FindSession root, int value) =>
      root.copyWith(highlightedResultIndex: value);

  static SearchResultDisplayStyle _getSearchResultDisplayStyle(
    FindSession root,
  ) => root.searchResultDisplayStyle;

  static FindSession _setSearchResultDisplayStyle(
    FindSession root,
    SearchResultDisplayStyle value,
  ) => root.copyWith(searchResultDisplayStyle: value);
}
