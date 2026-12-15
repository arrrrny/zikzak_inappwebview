// dart format width=80
part of 'web_history_item.dart';

// ignore_for_file: UNNECESSARY_CAST
// ignore_for_file: type=lint
final class _ZorphyCopyWithSentinel {
  const _ZorphyCopyWithSentinel();
}

const Object _sentinel = _ZorphyCopyWithSentinel();
bool _zorphyCopyWithIdentical(Object? a, Object? b) {
  return identical(a, b);
}

final class WebHistoryItem
    implements
        ZorphyValueBase,
        ZorphyBoundedWireEncodable,
        _$WebHistoryItemRich {
  const WebHistoryItem.fromTrusted({
    this.originalUrlWire,
    this.title,
    this.urlWire,
    this.index,
    this.offset,
    this.entryId,
  });

  final Object? originalUrlWire;

  final String? title;

  final Object? urlWire;

  final int? index;

  final int? offset;

  final int? entryId;

  static const WebHistoryItemLenses lenses = WebHistoryItemLenses();

  static const String originalUrlWirePointer = '/originalUrl';

  static const String titlePointer = '/title';

  static const String urlWirePointer = '/url';

  static const String indexPointer = '/index';

  static const String offsetPointer = '/offset';

  static const String entryIdPointer = '/entryId';

  WebHistoryItemCopyWith get copyWith => _WebHistoryItemCopyWith(this);

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) return true;
    return other is WebHistoryItem &&
        this.originalUrlWire == other.originalUrlWire &&
        this.title == other.title &&
        this.urlWire == other.urlWire &&
        this.index == other.index &&
        this.offset == other.offset &&
        this.entryId == other.entryId;
  }

  @override
  int get hashCode =>
      Object.hashAll([originalUrlWire, title, urlWire, index, offset, entryId]);

  @override
  String toString() =>
      'WebHistoryItem(originalUrlWire: ${originalUrlWire}, title: ${title}, urlWire: ${urlWire}, index: ${index}, offset: ${offset}, entryId: ${entryId})';

  WebUri? get originalUrl => _originalUrlFromJson(originalUrlWire);

  WebUri? get url => _urlFromJson(urlWire);

  static ZorphyBoundaryResult<WebHistoryItem> fromWire(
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
      return BoundaryErr<WebHistoryItem>(
        targetType: 'WebHistoryItem',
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
          'originalUrl',
          'title',
          'url',
          'index',
          'offset',
          'entryId',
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
    final Object? raw_originalUrlWire = rawMap['originalUrl'];
    Object? _originalUrlWire;
    if (raw_originalUrlWire != null) {
      _originalUrlWire = _boundaryAs<Object>(
        raw_originalUrlWire,
        originalUrlWirePointer,
        violations,
      );
    }
    final Object? raw_title = rawMap['title'];
    String? _title;
    if (raw_title != null) {
      _title = _boundaryAs<String>(raw_title, titlePointer, violations);
    }
    final Object? raw_urlWire = rawMap['url'];
    Object? _urlWire;
    if (raw_urlWire != null) {
      _urlWire = _boundaryAs<Object>(raw_urlWire, urlWirePointer, violations);
    }
    final Object? raw_index = rawMap['index'];
    int? _index;
    if (raw_index != null) {
      _index = _boundaryAs<int>(raw_index, indexPointer, violations);
    }
    final Object? raw_offset = rawMap['offset'];
    int? _offset;
    if (raw_offset != null) {
      _offset = _boundaryAs<int>(raw_offset, offsetPointer, violations);
    }
    final Object? raw_entryId = rawMap['entryId'];
    int? _entryId;
    if (raw_entryId != null) {
      _entryId = _boundaryAs<int>(raw_entryId, entryIdPointer, violations);
    }
    if (violations.isNotEmpty) {
      return BoundaryErr<WebHistoryItem>(
        targetType: 'WebHistoryItem',
        violations: violations,
      );
    }
    return BoundaryOk<WebHistoryItem>(
      WebHistoryItem.fromTrusted(
        originalUrlWire: _originalUrlWire,
        title: _title,
        urlWire: _urlWire,
        index: _index,
        offset: _offset,
        entryId: _entryId,
      ),
    );
  }

  Map<String, Object?> toWire({int depth = 0, int maxDepth = 64}) {
    if (depth > maxDepth) {
      throw StateError(
        'max_depth_exceeded: depth $depth > maxDepth $maxDepth while encoding WebHistoryItem',
      );
    }
    final map = <String, Object?>{};
    final _originalUrlWire = this.originalUrlWire;
    if (_originalUrlWire != null) {
      map['originalUrl'] = _originalUrlWire;
    }
    final _title = this.title;
    if (_title != null) {
      map['title'] = _title;
    }
    final _urlWire = this.urlWire;
    if (_urlWire != null) {
      map['url'] = _urlWire;
    }
    final _index = this.index;
    if (_index != null) {
      map['index'] = _index;
    }
    final _offset = this.offset;
    if (_offset != null) {
      map['offset'] = _offset;
    }
    final _entryId = this.entryId;
    if (_entryId != null) {
      map['entryId'] = _entryId;
    }
    return map;
  }

  static ZorphyBoundaryResult<WebHistoryItem> fromJson(
    Map<String, dynamic> json,
  ) {
    return WebHistoryItem.fromWire(json);
  }

  Map<String, dynamic> toJson() {
    return toWire();
  }

  /// Resolves a JSON Pointer into a [ZorphyLens] over [WebHistoryItem].
  ///
  /// One switch step per segment, so a pointer costs O(depth)
  /// — no regex, no mirrors, no reflective lookup.
  ///
  /// A pointer this node does not carry answers `null`.
  static ZorphyLens<WebHistoryItem, Object?>? resolvePath(String pointer) {
    return switch (pointer) {
      originalUrlWirePointer => ZorphyLens<WebHistoryItem, Object?>(
        path: originalUrlWirePointer,
        get: (root) => root.originalUrlWire,
        set: (root, value) => root.copyWith(originalUrlWire: value as Object?),
      ),
      titlePointer => ZorphyLens<WebHistoryItem, Object?>(
        path: titlePointer,
        get: (root) => root.title,
        set: (root, value) => root.copyWith(title: value as String?),
      ),
      urlWirePointer => ZorphyLens<WebHistoryItem, Object?>(
        path: urlWirePointer,
        get: (root) => root.urlWire,
        set: (root, value) => root.copyWith(urlWire: value as Object?),
      ),
      indexPointer => ZorphyLens<WebHistoryItem, Object?>(
        path: indexPointer,
        get: (root) => root.index,
        set: (root, value) => root.copyWith(index: value as int?),
      ),
      offsetPointer => ZorphyLens<WebHistoryItem, Object?>(
        path: offsetPointer,
        get: (root) => root.offset,
        set: (root, value) => root.copyWith(offset: value as int?),
      ),
      entryIdPointer => ZorphyLens<WebHistoryItem, Object?>(
        path: entryIdPointer,
        get: (root) => root.entryId,
        set: (root, value) => root.copyWith(entryId: value as int?),
      ),
      _ => null,
    };
  }
}

abstract interface class WebHistoryItemCopyWith {
  WebHistoryItem call({
    Object? originalUrlWire,
    String? title,
    Object? urlWire,
    int? index,
    int? offset,
    int? entryId,
  });
}

final class _WebHistoryItemCopyWith implements WebHistoryItemCopyWith {
  const _WebHistoryItemCopyWith(this._value);

  final WebHistoryItem _value;

  @override
  WebHistoryItem call({
    Object? originalUrlWire = _sentinel,
    Object? title = _sentinel,
    Object? urlWire = _sentinel,
    Object? index = _sentinel,
    Object? offset = _sentinel,
    Object? entryId = _sentinel,
  }) {
    _value;
    return WebHistoryItem.fromTrusted(
      originalUrlWire: _zorphyCopyWithIdentical(originalUrlWire, _sentinel)
          ? _value.originalUrlWire
          : originalUrlWire as Object?,
      title: _zorphyCopyWithIdentical(title, _sentinel)
          ? _value.title
          : title as String?,
      urlWire: _zorphyCopyWithIdentical(urlWire, _sentinel)
          ? _value.urlWire
          : urlWire as Object?,
      index: _zorphyCopyWithIdentical(index, _sentinel)
          ? _value.index
          : index as int?,
      offset: _zorphyCopyWithIdentical(offset, _sentinel)
          ? _value.offset
          : offset as int?,
      entryId: _zorphyCopyWithIdentical(entryId, _sentinel)
          ? _value.entryId
          : entryId as int?,
    );
  }
}

class WebHistoryItemMockData {
  WebHistoryItemMockData._();

  static WebHistoryItem single({int seed = 0, int depth = 0}) {
    return WebHistoryItem.fromTrusted(
      title: 'title-${seed}',
      index: seed % 97 + 66,
      offset: seed % 97 + 347,
      entryId: seed % 97 + 645,
    );
  }

  static WebHistoryItem? maybeSingle({int seed = 0, int depth = 0}) {
    try {
      return single(seed: seed, depth: depth);
    } on UnsupportedError {
      return null;
    }
  }

  static List<WebHistoryItem> list({int count = 10}) {
    return List<WebHistoryItem>.generate(count, (index) => single(seed: index));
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

/// Typed lenses over [WebHistoryItem] — one per writable field.
///
/// Compose with `then` to reach a nested value:
/// `WebHistoryItem.lenses.<field>.then(<Nested>.lenses.<leaf>)`.
final class WebHistoryItemLenses {
  const WebHistoryItemLenses();

  ZorphyLens<WebHistoryItem, Object?> get originalUrlWire =>
      const ZorphyLens<WebHistoryItem, Object?>(
        path: WebHistoryItem.originalUrlWirePointer,
        get: _getOriginalUrlWire,
        set: _setOriginalUrlWire,
      );

  static Object? _getOriginalUrlWire(WebHistoryItem root) =>
      root.originalUrlWire;

  static WebHistoryItem _setOriginalUrlWire(
    WebHistoryItem root,
    Object? value,
  ) => root.copyWith(originalUrlWire: value);

  ZorphyLens<WebHistoryItem, String?> get title =>
      const ZorphyLens<WebHistoryItem, String?>(
        path: WebHistoryItem.titlePointer,
        get: _getTitle,
        set: _setTitle,
      );

  static String? _getTitle(WebHistoryItem root) => root.title;

  static WebHistoryItem _setTitle(WebHistoryItem root, String? value) =>
      root.copyWith(title: value);

  ZorphyLens<WebHistoryItem, Object?> get urlWire =>
      const ZorphyLens<WebHistoryItem, Object?>(
        path: WebHistoryItem.urlWirePointer,
        get: _getUrlWire,
        set: _setUrlWire,
      );

  static Object? _getUrlWire(WebHistoryItem root) => root.urlWire;

  static WebHistoryItem _setUrlWire(WebHistoryItem root, Object? value) =>
      root.copyWith(urlWire: value);

  ZorphyLens<WebHistoryItem, int?> get index =>
      const ZorphyLens<WebHistoryItem, int?>(
        path: WebHistoryItem.indexPointer,
        get: _getIndex,
        set: _setIndex,
      );

  static int? _getIndex(WebHistoryItem root) => root.index;

  static WebHistoryItem _setIndex(WebHistoryItem root, int? value) =>
      root.copyWith(index: value);

  ZorphyLens<WebHistoryItem, int?> get offset =>
      const ZorphyLens<WebHistoryItem, int?>(
        path: WebHistoryItem.offsetPointer,
        get: _getOffset,
        set: _setOffset,
      );

  static int? _getOffset(WebHistoryItem root) => root.offset;

  static WebHistoryItem _setOffset(WebHistoryItem root, int? value) =>
      root.copyWith(offset: value);

  ZorphyLens<WebHistoryItem, int?> get entryId =>
      const ZorphyLens<WebHistoryItem, int?>(
        path: WebHistoryItem.entryIdPointer,
        get: _getEntryId,
        set: _setEntryId,
      );

  static int? _getEntryId(WebHistoryItem root) => root.entryId;

  static WebHistoryItem _setEntryId(WebHistoryItem root, int? value) =>
      root.copyWith(entryId: value);
}

/// Typed field descriptors over [WebHistoryItem] — one
/// `ZorphyField` per payload field, inherited fields
/// included (issue #247).
///
/// Query with the predicate methods, sort with `asc` /
/// `desc`, resolve wire pointers through
/// `WebHistoryItemFields.all`.
abstract final class WebHistoryItemFields {
  static const ZorphyField<WebHistoryItem, Object?> originalUrlWire =
      ZorphyField<WebHistoryItem, Object?>(
        name: 'originalUrlWire',
        jsonKey: 'originalUrl',
        pointer: WebHistoryItem.originalUrlWirePointer,
        wireName: 'originalUrl',
        get: _getOriginalUrlWire,
        set: _setOriginalUrlWire,
      );

  static const ZorphyField<WebHistoryItem, String?> title =
      ZorphyField<WebHistoryItem, String?>(
        name: 'title',
        jsonKey: 'title',
        pointer: WebHistoryItem.titlePointer,
        get: _getTitle,
        set: _setTitle,
      );

  static const ZorphyField<WebHistoryItem, Object?> urlWire =
      ZorphyField<WebHistoryItem, Object?>(
        name: 'urlWire',
        jsonKey: 'url',
        pointer: WebHistoryItem.urlWirePointer,
        wireName: 'url',
        get: _getUrlWire,
        set: _setUrlWire,
      );

  static const ZorphyField<WebHistoryItem, int?> index =
      ZorphyField<WebHistoryItem, int?>(
        name: 'index',
        jsonKey: 'index',
        pointer: WebHistoryItem.indexPointer,
        get: _getIndex,
        set: _setIndex,
      );

  static const ZorphyField<WebHistoryItem, int?> offset =
      ZorphyField<WebHistoryItem, int?>(
        name: 'offset',
        jsonKey: 'offset',
        pointer: WebHistoryItem.offsetPointer,
        get: _getOffset,
        set: _setOffset,
      );

  static const ZorphyField<WebHistoryItem, int?> entryId =
      ZorphyField<WebHistoryItem, int?>(
        name: 'entryId',
        jsonKey: 'entryId',
        pointer: WebHistoryItem.entryIdPointer,
        get: _getEntryId,
        set: _setEntryId,
      );

  static final List<ZorphyField<WebHistoryItem, Object?>> all =
      List.unmodifiable([
        originalUrlWire.asObject,
        title.asObject,
        urlWire.asObject,
        index.asObject,
        offset.asObject,
        entryId.asObject,
      ]);

  static Object? _getOriginalUrlWire(WebHistoryItem root) =>
      root.originalUrlWire;

  static WebHistoryItem _setOriginalUrlWire(
    WebHistoryItem root,
    Object? value,
  ) => root.copyWith(originalUrlWire: value);

  static String? _getTitle(WebHistoryItem root) => root.title;

  static WebHistoryItem _setTitle(WebHistoryItem root, String? value) =>
      root.copyWith(title: value);

  static Object? _getUrlWire(WebHistoryItem root) => root.urlWire;

  static WebHistoryItem _setUrlWire(WebHistoryItem root, Object? value) =>
      root.copyWith(urlWire: value);

  static int? _getIndex(WebHistoryItem root) => root.index;

  static WebHistoryItem _setIndex(WebHistoryItem root, int? value) =>
      root.copyWith(index: value);

  static int? _getOffset(WebHistoryItem root) => root.offset;

  static WebHistoryItem _setOffset(WebHistoryItem root, int? value) =>
      root.copyWith(offset: value);

  static int? _getEntryId(WebHistoryItem root) => root.entryId;

  static WebHistoryItem _setEntryId(WebHistoryItem root, int? value) =>
      root.copyWith(entryId: value);
}
