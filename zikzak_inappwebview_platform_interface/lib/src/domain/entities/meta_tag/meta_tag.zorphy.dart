// dart format width=80
part of 'meta_tag.dart';

// ignore_for_file: UNNECESSARY_CAST
// ignore_for_file: type=lint
final class _ZorphyCopyWithSentinel {
  const _ZorphyCopyWithSentinel();
}

const Object _sentinel = _ZorphyCopyWithSentinel();
bool _zorphyCopyWithIdentical(Object? a, Object? b) {
  return identical(a, b);
}

final class MetaTag implements ZorphyValueBase, ZorphyBoundedWireEncodable {
  MetaTag.fromTrusted({this.name, this.content, List<MetaTagAttribute>? attrs})
    : attrs = attrs == null ? null : List<MetaTagAttribute>.unmodifiable(attrs);

  final String? name;

  final String? content;

  final List<MetaTagAttribute>? attrs;

  static const MetaTagLenses lenses = MetaTagLenses();

  static const String namePointer = '/name';

  static const String contentPointer = '/content';

  static const String attrsPointer = '/attrs';

  MetaTagCopyWith get copyWith => _MetaTagCopyWith(this);

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) return true;
    return other is MetaTag &&
        this.name == other.name &&
        this.content == other.content &&
        ZorphyCollections.equals(this.attrs, other.attrs);
  }

  @override
  int get hashCode =>
      Object.hashAll([name, content, ZorphyCollections.hash(attrs)]);

  @override
  String toString() =>
      'MetaTag(name: ${name}, content: ${content}, attrs: ${attrs})';

  static ZorphyBoundaryResult<MetaTag> fromWire(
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
      return BoundaryErr<MetaTag>(
        targetType: 'MetaTag',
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
        if (!<String>{'name', 'content', 'attrs'}.contains(key)) {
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
    final Object? raw_name = rawMap['name'];
    String? _name;
    if (raw_name != null) {
      _name = _boundaryAs<String>(raw_name, namePointer, violations);
    }
    final Object? raw_content = rawMap['content'];
    String? _content;
    if (raw_content != null) {
      _content = _boundaryAs<String>(raw_content, contentPointer, violations);
    }
    final Object? raw_attrs = rawMap['attrs'];
    List<MetaTagAttribute>? _attrs;
    if (raw_attrs != null) {
      final list_attrs = _boundaryList(raw_attrs, attrsPointer, violations);
      if (list_attrs != null) {
        final decoded_attrs = <MetaTagAttribute>[];
        for (var i = 0; i < list_attrs.length; i++) {
          final path_attrs = attrsPointer + '[$i]';
          final element_attrs = _boundaryObject(
            list_attrs[i],
            path_attrs,
            violations,
          );
          if (element_attrs != null) {
            MetaTagAttribute.fromWire(
              element_attrs,
              mode: mode,
              depth: depth + 1,
              maxDepth: maxDepth,
            ).fold(
              (value) => decoded_attrs.add(value),
              (error) => violations.addAll(
                _boundaryPrefix(error.violations, path_attrs),
              ),
            );
          }
        }
        _attrs = decoded_attrs;
      }
    }
    if (violations.isNotEmpty) {
      return BoundaryErr<MetaTag>(
        targetType: 'MetaTag',
        violations: violations,
      );
    }
    return BoundaryOk<MetaTag>(
      MetaTag.fromTrusted(name: _name, content: _content, attrs: _attrs),
    );
  }

  Map<String, Object?> toWire({int depth = 0, int maxDepth = 64}) {
    if (depth > maxDepth) {
      throw StateError(
        'max_depth_exceeded: depth $depth > maxDepth $maxDepth while encoding MetaTag',
      );
    }
    final map = <String, Object?>{};
    final _name = this.name;
    if (_name != null) {
      map['name'] = _name;
    }
    final _content = this.content;
    if (_content != null) {
      map['content'] = _content;
    }
    final _attrs = this.attrs;
    if (_attrs != null) {
      map['attrs'] = _attrs
          .map((e) => e.toWire(depth: depth + 1, maxDepth: maxDepth))
          .toList();
    }
    return map;
  }

  static ZorphyBoundaryResult<MetaTag> fromJson(Map<String, dynamic> json) {
    return MetaTag.fromWire(json);
  }

  Map<String, dynamic> toJson() {
    return toWire();
  }

  /// Resolves a JSON Pointer into a [ZorphyLens] over [MetaTag].
  ///
  /// One switch step per segment, so a pointer costs O(depth)
  /// — no regex, no mirrors, no reflective lookup.
  ///
  /// A pointer this node does not carry answers `null`.
  static ZorphyLens<MetaTag, Object?>? resolvePath(String pointer) {
    return switch (pointer) {
      namePointer => ZorphyLens<MetaTag, Object?>(
        path: namePointer,
        get: (root) => root.name,
        set: (root, value) => root.copyWith(name: value as String?),
      ),
      contentPointer => ZorphyLens<MetaTag, Object?>(
        path: contentPointer,
        get: (root) => root.content,
        set: (root, value) => root.copyWith(content: value as String?),
      ),
      attrsPointer => ZorphyLens<MetaTag, Object?>(
        path: attrsPointer,
        get: (root) => root.attrs,
        set: (root, value) =>
            root.copyWith(attrs: value as List<MetaTagAttribute>?),
      ),
      _ => null,
    };
  }
}

abstract interface class MetaTagCopyWith {
  MetaTag call({String? name, String? content, List<MetaTagAttribute>? attrs});
}

final class _MetaTagCopyWith implements MetaTagCopyWith {
  const _MetaTagCopyWith(this._value);

  final MetaTag _value;

  @override
  MetaTag call({
    Object? name = _sentinel,
    Object? content = _sentinel,
    Object? attrs = _sentinel,
  }) {
    _value;
    return MetaTag.fromTrusted(
      name: _zorphyCopyWithIdentical(name, _sentinel)
          ? _value.name
          : name as String?,
      content: _zorphyCopyWithIdentical(content, _sentinel)
          ? _value.content
          : content as String?,
      attrs: _zorphyCopyWithIdentical(attrs, _sentinel)
          ? _value.attrs
          : attrs as List<MetaTagAttribute>?,
    );
  }
}

class MetaTagMockData {
  MetaTagMockData._();

  static MetaTag single({int seed = 0, int depth = 0}) {
    if (depth > 8) {
      throw UnsupportedError(
        'MetaTagMockData cannot seed a cyclic contract graph: the nested chain is deeper than 8 levels',
      );
    }
    return MetaTag.fromTrusted(
      name: 'name-${seed}',
      content: 'content-${seed}',
      attrs: [
        ?MetaTagAttributeMockData.maybeSingle(seed: seed, depth: depth + 1),
      ],
    );
  }

  static MetaTag? maybeSingle({int seed = 0, int depth = 0}) {
    try {
      return single(seed: seed, depth: depth);
    } on UnsupportedError {
      return null;
    }
  }

  static List<MetaTag> list({int count = 10}) {
    return List<MetaTag>.generate(count, (index) => single(seed: index));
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

/// Typed lenses over [MetaTag] — one per writable field.
///
/// Compose with `then` to reach a nested value:
/// `MetaTag.lenses.<field>.then(<Nested>.lenses.<leaf>)`.
final class MetaTagLenses {
  const MetaTagLenses();

  ZorphyLens<MetaTag, String?> get name => const ZorphyLens<MetaTag, String?>(
    path: MetaTag.namePointer,
    get: _getName,
    set: _setName,
  );

  static String? _getName(MetaTag root) => root.name;

  static MetaTag _setName(MetaTag root, String? value) =>
      root.copyWith(name: value);

  ZorphyLens<MetaTag, String?> get content =>
      const ZorphyLens<MetaTag, String?>(
        path: MetaTag.contentPointer,
        get: _getContent,
        set: _setContent,
      );

  static String? _getContent(MetaTag root) => root.content;

  static MetaTag _setContent(MetaTag root, String? value) =>
      root.copyWith(content: value);

  ZorphyLens<MetaTag, List<MetaTagAttribute>?> get attrs =>
      const ZorphyLens<MetaTag, List<MetaTagAttribute>?>(
        path: MetaTag.attrsPointer,
        get: _getAttrs,
        set: _setAttrs,
      );

  static List<MetaTagAttribute>? _getAttrs(MetaTag root) => root.attrs;

  static MetaTag _setAttrs(MetaTag root, List<MetaTagAttribute>? value) =>
      root.copyWith(attrs: value);
}

/// Typed field descriptors over [MetaTag] — one
/// `ZorphyField` per payload field, inherited fields
/// included (issue #247).
///
/// Query with the predicate methods, sort with `asc` /
/// `desc`, resolve wire pointers through
/// `MetaTagFields.all`.
abstract final class MetaTagFields {
  static const ZorphyField<MetaTag, String?> name =
      ZorphyField<MetaTag, String?>(
        name: 'name',
        jsonKey: 'name',
        pointer: MetaTag.namePointer,
        get: _getName,
        set: _setName,
      );

  static const ZorphyField<MetaTag, String?> content =
      ZorphyField<MetaTag, String?>(
        name: 'content',
        jsonKey: 'content',
        pointer: MetaTag.contentPointer,
        get: _getContent,
        set: _setContent,
      );

  static const ZorphyField<MetaTag, List<MetaTagAttribute>?> attrs =
      ZorphyField<MetaTag, List<MetaTagAttribute>?>(
        name: 'attrs',
        jsonKey: 'attrs',
        pointer: MetaTag.attrsPointer,
        get: _getAttrs,
        set: _setAttrs,
      );

  static final List<ZorphyField<MetaTag, Object?>> all = List.unmodifiable([
    name.asObject,
    content.asObject,
    attrs.asObject,
  ]);

  static String? _getName(MetaTag root) => root.name;

  static MetaTag _setName(MetaTag root, String? value) =>
      root.copyWith(name: value);

  static String? _getContent(MetaTag root) => root.content;

  static MetaTag _setContent(MetaTag root, String? value) =>
      root.copyWith(content: value);

  static List<MetaTagAttribute>? _getAttrs(MetaTag root) => root.attrs;

  static MetaTag _setAttrs(MetaTag root, List<MetaTagAttribute>? value) =>
      root.copyWith(attrs: value);
}
