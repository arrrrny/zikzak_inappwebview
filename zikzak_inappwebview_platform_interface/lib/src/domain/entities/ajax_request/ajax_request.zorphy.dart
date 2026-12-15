// dart format width=80
part of 'ajax_request.dart';

// ignore_for_file: UNNECESSARY_CAST
// ignore_for_file: type=lint
final class _ZorphyCopyWithSentinel {
  const _ZorphyCopyWithSentinel();
}

const Object _sentinel = _ZorphyCopyWithSentinel();
bool _zorphyCopyWithIdentical(Object? a, Object? b) {
  return identical(a, b);
}

final class AjaxRequest
    implements ZorphyValueBase, ZorphyBoundedWireEncodable, _$AjaxRequestRich {
  const AjaxRequest.fromTrusted({
    this.dataWire,
    this.method,
    this.urlWire,
    this.isAsync,
    this.user,
    this.password,
    this.withCredentials,
    this.headersWire,
    this.readyStateWire,
    this.status,
    this.responseURLWire,
    this.responseType,
    this.responseWire,
    this.responseText,
    this.responseXML,
    this.statusText,
    this.responseHeadersWire,
    this.eventWire,
    this.actionWire,
  });

  final Object? dataWire;

  final String? method;

  final Object? urlWire;

  final bool? isAsync;

  final String? user;

  final String? password;

  final bool? withCredentials;

  final Object? headersWire;

  final Object? readyStateWire;

  final int? status;

  final Object? responseURLWire;

  final String? responseType;

  final Object? responseWire;

  final String? responseText;

  final String? responseXML;

  final String? statusText;

  final Object? responseHeadersWire;

  final Object? eventWire;

  final Object? actionWire;

  static const AjaxRequestLenses lenses = AjaxRequestLenses();

  static const String dataWirePointer = '/data';

  static const String methodPointer = '/method';

  static const String urlWirePointer = '/url';

  static const String isAsyncPointer = '/isAsync';

  static const String userPointer = '/user';

  static const String passwordPointer = '/password';

  static const String withCredentialsPointer = '/withCredentials';

  static const String headersWirePointer = '/headers';

  static const String readyStateWirePointer = '/readyState';

  static const String statusPointer = '/status';

  static const String responseURLWirePointer = '/responseURL';

  static const String responseTypePointer = '/responseType';

  static const String responseWirePointer = '/response';

  static const String responseTextPointer = '/responseText';

  static const String responseXMLPointer = '/responseXML';

  static const String statusTextPointer = '/statusText';

  static const String responseHeadersWirePointer = '/responseHeaders';

  static const String eventWirePointer = '/event';

  static const String actionWirePointer = '/action';

  AjaxRequestCopyWith get copyWith => _AjaxRequestCopyWith(this);

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) return true;
    return other is AjaxRequest &&
        this.dataWire == other.dataWire &&
        this.method == other.method &&
        this.urlWire == other.urlWire &&
        this.isAsync == other.isAsync &&
        this.user == other.user &&
        this.password == other.password &&
        this.withCredentials == other.withCredentials &&
        this.headersWire == other.headersWire &&
        this.readyStateWire == other.readyStateWire &&
        this.status == other.status &&
        this.responseURLWire == other.responseURLWire &&
        this.responseType == other.responseType &&
        this.responseWire == other.responseWire &&
        this.responseText == other.responseText &&
        this.responseXML == other.responseXML &&
        this.statusText == other.statusText &&
        this.responseHeadersWire == other.responseHeadersWire &&
        this.eventWire == other.eventWire &&
        this.actionWire == other.actionWire;
  }

  @override
  int get hashCode => Object.hashAll([
    dataWire,
    method,
    urlWire,
    isAsync,
    user,
    password,
    withCredentials,
    headersWire,
    readyStateWire,
    status,
    responseURLWire,
    responseType,
    responseWire,
    responseText,
    responseXML,
    statusText,
    responseHeadersWire,
    eventWire,
    actionWire,
  ]);

  @override
  String toString() =>
      'AjaxRequest(dataWire: ${dataWire}, method: ${method}, urlWire: ${urlWire}, isAsync: ${isAsync}, user: ${user}, password: ${password}, withCredentials: ${withCredentials}, headersWire: ${headersWire}, readyStateWire: ${readyStateWire}, status: ${status}, responseURLWire: ${responseURLWire}, responseType: ${responseType}, responseWire: ${responseWire}, responseText: ${responseText}, responseXML: ${responseXML}, statusText: ${statusText}, responseHeadersWire: ${responseHeadersWire}, eventWire: ${eventWire}, actionWire: ${actionWire})';

  dynamic get data => dataWire;

  WebUri? get url => _urlFromJson(urlWire);

  AjaxRequestHeaders? get headers => _headersFromJson(headersWire);

  AjaxRequestReadyState? get readyState => _readyStateFromJson(readyStateWire);

  WebUri? get responseURL => _responseURLFromJson(responseURLWire);

  dynamic get response => responseWire;

  Map<String, dynamic>? get responseHeaders =>
      _responseHeadersFromJson(responseHeadersWire);

  AjaxRequestEvent? get event => _eventFromJson(eventWire);

  AjaxRequestAction? get action => actionWire == null
      ? AjaxRequestAction.PROCEED
      : _actionFromJson(actionWire);

  static ZorphyBoundaryResult<AjaxRequest> fromWire(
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
      return BoundaryErr<AjaxRequest>(
        targetType: 'AjaxRequest',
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
          'method',
          'url',
          'isAsync',
          'user',
          'password',
          'withCredentials',
          'headers',
          'readyState',
          'status',
          'responseURL',
          'responseType',
          'response',
          'responseText',
          'responseXML',
          'statusText',
          'responseHeaders',
          'event',
          'action',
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
    final Object? raw_dataWire = rawMap['data'];
    Object? _dataWire;
    if (raw_dataWire != null) {
      _dataWire = _boundaryAs<Object>(
        raw_dataWire,
        dataWirePointer,
        violations,
      );
    }
    final Object? raw_method = rawMap['method'];
    String? _method;
    if (raw_method != null) {
      _method = _boundaryAs<String>(raw_method, methodPointer, violations);
    }
    final Object? raw_urlWire = rawMap['url'];
    Object? _urlWire;
    if (raw_urlWire != null) {
      _urlWire = _boundaryAs<Object>(raw_urlWire, urlWirePointer, violations);
    }
    final Object? raw_isAsync = rawMap['isAsync'];
    bool? _isAsync;
    if (raw_isAsync != null) {
      _isAsync = _boundaryAs<bool>(raw_isAsync, isAsyncPointer, violations);
    }
    final Object? raw_user = rawMap['user'];
    String? _user;
    if (raw_user != null) {
      _user = _boundaryAs<String>(raw_user, userPointer, violations);
    }
    final Object? raw_password = rawMap['password'];
    String? _password;
    if (raw_password != null) {
      _password = _boundaryAs<String>(
        raw_password,
        passwordPointer,
        violations,
      );
    }
    final Object? raw_withCredentials = rawMap['withCredentials'];
    bool? _withCredentials;
    if (raw_withCredentials != null) {
      _withCredentials = _boundaryAs<bool>(
        raw_withCredentials,
        withCredentialsPointer,
        violations,
      );
    }
    final Object? raw_headersWire = rawMap['headers'];
    Object? _headersWire;
    if (raw_headersWire != null) {
      _headersWire = _boundaryAs<Object>(
        raw_headersWire,
        headersWirePointer,
        violations,
      );
    }
    final Object? raw_readyStateWire = rawMap['readyState'];
    Object? _readyStateWire;
    if (raw_readyStateWire != null) {
      _readyStateWire = _boundaryAs<Object>(
        raw_readyStateWire,
        readyStateWirePointer,
        violations,
      );
    }
    final Object? raw_status = rawMap['status'];
    int? _status;
    if (raw_status != null) {
      _status = _boundaryAs<int>(raw_status, statusPointer, violations);
    }
    final Object? raw_responseURLWire = rawMap['responseURL'];
    Object? _responseURLWire;
    if (raw_responseURLWire != null) {
      _responseURLWire = _boundaryAs<Object>(
        raw_responseURLWire,
        responseURLWirePointer,
        violations,
      );
    }
    final Object? raw_responseType = rawMap['responseType'];
    String? _responseType;
    if (raw_responseType != null) {
      _responseType = _boundaryAs<String>(
        raw_responseType,
        responseTypePointer,
        violations,
      );
    }
    final Object? raw_responseWire = rawMap['response'];
    Object? _responseWire;
    if (raw_responseWire != null) {
      _responseWire = _boundaryAs<Object>(
        raw_responseWire,
        responseWirePointer,
        violations,
      );
    }
    final Object? raw_responseText = rawMap['responseText'];
    String? _responseText;
    if (raw_responseText != null) {
      _responseText = _boundaryAs<String>(
        raw_responseText,
        responseTextPointer,
        violations,
      );
    }
    final Object? raw_responseXML = rawMap['responseXML'];
    String? _responseXML;
    if (raw_responseXML != null) {
      _responseXML = _boundaryAs<String>(
        raw_responseXML,
        responseXMLPointer,
        violations,
      );
    }
    final Object? raw_statusText = rawMap['statusText'];
    String? _statusText;
    if (raw_statusText != null) {
      _statusText = _boundaryAs<String>(
        raw_statusText,
        statusTextPointer,
        violations,
      );
    }
    final Object? raw_responseHeadersWire = rawMap['responseHeaders'];
    Object? _responseHeadersWire;
    if (raw_responseHeadersWire != null) {
      _responseHeadersWire = _boundaryAs<Object>(
        raw_responseHeadersWire,
        responseHeadersWirePointer,
        violations,
      );
    }
    final Object? raw_eventWire = rawMap['event'];
    Object? _eventWire;
    if (raw_eventWire != null) {
      _eventWire = _boundaryAs<Object>(
        raw_eventWire,
        eventWirePointer,
        violations,
      );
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
      return BoundaryErr<AjaxRequest>(
        targetType: 'AjaxRequest',
        violations: violations,
      );
    }
    return BoundaryOk<AjaxRequest>(
      AjaxRequest.fromTrusted(
        dataWire: _dataWire,
        method: _method,
        urlWire: _urlWire,
        isAsync: _isAsync,
        user: _user,
        password: _password,
        withCredentials: _withCredentials,
        headersWire: _headersWire,
        readyStateWire: _readyStateWire,
        status: _status,
        responseURLWire: _responseURLWire,
        responseType: _responseType,
        responseWire: _responseWire,
        responseText: _responseText,
        responseXML: _responseXML,
        statusText: _statusText,
        responseHeadersWire: _responseHeadersWire,
        eventWire: _eventWire,
        actionWire: _actionWire,
      ),
    );
  }

  Map<String, Object?> toWire({int depth = 0, int maxDepth = 64}) {
    if (depth > maxDepth) {
      throw StateError(
        'max_depth_exceeded: depth $depth > maxDepth $maxDepth while encoding AjaxRequest',
      );
    }
    final map = <String, Object?>{};
    final _dataWire = this.dataWire;
    if (_dataWire != null) {
      map['data'] = _dataWire;
    }
    final _method = this.method;
    if (_method != null) {
      map['method'] = _method;
    }
    final _urlWire = this.urlWire;
    if (_urlWire != null) {
      map['url'] = _urlWire;
    }
    final _isAsync = this.isAsync;
    if (_isAsync != null) {
      map['isAsync'] = _isAsync;
    }
    final _user = this.user;
    if (_user != null) {
      map['user'] = _user;
    }
    final _password = this.password;
    if (_password != null) {
      map['password'] = _password;
    }
    final _withCredentials = this.withCredentials;
    if (_withCredentials != null) {
      map['withCredentials'] = _withCredentials;
    }
    final _headersWire = this.headersWire;
    if (_headersWire != null) {
      map['headers'] = _headersWire;
    }
    final _readyStateWire = this.readyStateWire;
    if (_readyStateWire != null) {
      map['readyState'] = _readyStateWire;
    }
    final _status = this.status;
    if (_status != null) {
      map['status'] = _status;
    }
    final _responseURLWire = this.responseURLWire;
    if (_responseURLWire != null) {
      map['responseURL'] = _responseURLWire;
    }
    final _responseType = this.responseType;
    if (_responseType != null) {
      map['responseType'] = _responseType;
    }
    final _responseWire = this.responseWire;
    if (_responseWire != null) {
      map['response'] = _responseWire;
    }
    final _responseText = this.responseText;
    if (_responseText != null) {
      map['responseText'] = _responseText;
    }
    final _responseXML = this.responseXML;
    if (_responseXML != null) {
      map['responseXML'] = _responseXML;
    }
    final _statusText = this.statusText;
    if (_statusText != null) {
      map['statusText'] = _statusText;
    }
    final _responseHeadersWire = this.responseHeadersWire;
    if (_responseHeadersWire != null) {
      map['responseHeaders'] = _responseHeadersWire;
    }
    final _eventWire = this.eventWire;
    if (_eventWire != null) {
      map['event'] = _eventWire;
    }
    final _actionWire = this.actionWire;
    if (_actionWire != null) {
      map['action'] = _actionWire;
    }
    return map;
  }

  static ZorphyBoundaryResult<AjaxRequest> fromJson(Map<String, dynamic> json) {
    return AjaxRequest.fromWire(json);
  }

  Map<String, dynamic> toJson() {
    return toWire();
  }

  /// Resolves a JSON Pointer into a [ZorphyLens] over [AjaxRequest].
  ///
  /// One switch step per segment, so a pointer costs O(depth)
  /// — no regex, no mirrors, no reflective lookup.
  ///
  /// A pointer this node does not carry answers `null`.
  static ZorphyLens<AjaxRequest, Object?>? resolvePath(String pointer) {
    return switch (pointer) {
      dataWirePointer => ZorphyLens<AjaxRequest, Object?>(
        path: dataWirePointer,
        get: (root) => root.dataWire,
        set: (root, value) => root.copyWith(dataWire: value as Object?),
      ),
      methodPointer => ZorphyLens<AjaxRequest, Object?>(
        path: methodPointer,
        get: (root) => root.method,
        set: (root, value) => root.copyWith(method: value as String?),
      ),
      urlWirePointer => ZorphyLens<AjaxRequest, Object?>(
        path: urlWirePointer,
        get: (root) => root.urlWire,
        set: (root, value) => root.copyWith(urlWire: value as Object?),
      ),
      isAsyncPointer => ZorphyLens<AjaxRequest, Object?>(
        path: isAsyncPointer,
        get: (root) => root.isAsync,
        set: (root, value) => root.copyWith(isAsync: value as bool?),
      ),
      userPointer => ZorphyLens<AjaxRequest, Object?>(
        path: userPointer,
        get: (root) => root.user,
        set: (root, value) => root.copyWith(user: value as String?),
      ),
      passwordPointer => ZorphyLens<AjaxRequest, Object?>(
        path: passwordPointer,
        get: (root) => root.password,
        set: (root, value) => root.copyWith(password: value as String?),
      ),
      withCredentialsPointer => ZorphyLens<AjaxRequest, Object?>(
        path: withCredentialsPointer,
        get: (root) => root.withCredentials,
        set: (root, value) => root.copyWith(withCredentials: value as bool?),
      ),
      headersWirePointer => ZorphyLens<AjaxRequest, Object?>(
        path: headersWirePointer,
        get: (root) => root.headersWire,
        set: (root, value) => root.copyWith(headersWire: value as Object?),
      ),
      readyStateWirePointer => ZorphyLens<AjaxRequest, Object?>(
        path: readyStateWirePointer,
        get: (root) => root.readyStateWire,
        set: (root, value) => root.copyWith(readyStateWire: value as Object?),
      ),
      statusPointer => ZorphyLens<AjaxRequest, Object?>(
        path: statusPointer,
        get: (root) => root.status,
        set: (root, value) => root.copyWith(status: value as int?),
      ),
      responseURLWirePointer => ZorphyLens<AjaxRequest, Object?>(
        path: responseURLWirePointer,
        get: (root) => root.responseURLWire,
        set: (root, value) => root.copyWith(responseURLWire: value as Object?),
      ),
      responseTypePointer => ZorphyLens<AjaxRequest, Object?>(
        path: responseTypePointer,
        get: (root) => root.responseType,
        set: (root, value) => root.copyWith(responseType: value as String?),
      ),
      responseWirePointer => ZorphyLens<AjaxRequest, Object?>(
        path: responseWirePointer,
        get: (root) => root.responseWire,
        set: (root, value) => root.copyWith(responseWire: value as Object?),
      ),
      responseTextPointer => ZorphyLens<AjaxRequest, Object?>(
        path: responseTextPointer,
        get: (root) => root.responseText,
        set: (root, value) => root.copyWith(responseText: value as String?),
      ),
      responseXMLPointer => ZorphyLens<AjaxRequest, Object?>(
        path: responseXMLPointer,
        get: (root) => root.responseXML,
        set: (root, value) => root.copyWith(responseXML: value as String?),
      ),
      statusTextPointer => ZorphyLens<AjaxRequest, Object?>(
        path: statusTextPointer,
        get: (root) => root.statusText,
        set: (root, value) => root.copyWith(statusText: value as String?),
      ),
      responseHeadersWirePointer => ZorphyLens<AjaxRequest, Object?>(
        path: responseHeadersWirePointer,
        get: (root) => root.responseHeadersWire,
        set: (root, value) =>
            root.copyWith(responseHeadersWire: value as Object?),
      ),
      eventWirePointer => ZorphyLens<AjaxRequest, Object?>(
        path: eventWirePointer,
        get: (root) => root.eventWire,
        set: (root, value) => root.copyWith(eventWire: value as Object?),
      ),
      actionWirePointer => ZorphyLens<AjaxRequest, Object?>(
        path: actionWirePointer,
        get: (root) => root.actionWire,
        set: (root, value) => root.copyWith(actionWire: value as Object?),
      ),
      _ => null,
    };
  }
}

abstract interface class AjaxRequestCopyWith {
  AjaxRequest call({
    Object? dataWire,
    String? method,
    Object? urlWire,
    bool? isAsync,
    String? user,
    String? password,
    bool? withCredentials,
    Object? headersWire,
    Object? readyStateWire,
    int? status,
    Object? responseURLWire,
    String? responseType,
    Object? responseWire,
    String? responseText,
    String? responseXML,
    String? statusText,
    Object? responseHeadersWire,
    Object? eventWire,
    Object? actionWire,
  });
}

final class _AjaxRequestCopyWith implements AjaxRequestCopyWith {
  const _AjaxRequestCopyWith(this._value);

  final AjaxRequest _value;

  @override
  AjaxRequest call({
    Object? dataWire = _sentinel,
    Object? method = _sentinel,
    Object? urlWire = _sentinel,
    Object? isAsync = _sentinel,
    Object? user = _sentinel,
    Object? password = _sentinel,
    Object? withCredentials = _sentinel,
    Object? headersWire = _sentinel,
    Object? readyStateWire = _sentinel,
    Object? status = _sentinel,
    Object? responseURLWire = _sentinel,
    Object? responseType = _sentinel,
    Object? responseWire = _sentinel,
    Object? responseText = _sentinel,
    Object? responseXML = _sentinel,
    Object? statusText = _sentinel,
    Object? responseHeadersWire = _sentinel,
    Object? eventWire = _sentinel,
    Object? actionWire = _sentinel,
  }) {
    _value;
    return AjaxRequest.fromTrusted(
      dataWire: _zorphyCopyWithIdentical(dataWire, _sentinel)
          ? _value.dataWire
          : dataWire as Object?,
      method: _zorphyCopyWithIdentical(method, _sentinel)
          ? _value.method
          : method as String?,
      urlWire: _zorphyCopyWithIdentical(urlWire, _sentinel)
          ? _value.urlWire
          : urlWire as Object?,
      isAsync: _zorphyCopyWithIdentical(isAsync, _sentinel)
          ? _value.isAsync
          : isAsync as bool?,
      user: _zorphyCopyWithIdentical(user, _sentinel)
          ? _value.user
          : user as String?,
      password: _zorphyCopyWithIdentical(password, _sentinel)
          ? _value.password
          : password as String?,
      withCredentials: _zorphyCopyWithIdentical(withCredentials, _sentinel)
          ? _value.withCredentials
          : withCredentials as bool?,
      headersWire: _zorphyCopyWithIdentical(headersWire, _sentinel)
          ? _value.headersWire
          : headersWire as Object?,
      readyStateWire: _zorphyCopyWithIdentical(readyStateWire, _sentinel)
          ? _value.readyStateWire
          : readyStateWire as Object?,
      status: _zorphyCopyWithIdentical(status, _sentinel)
          ? _value.status
          : status as int?,
      responseURLWire: _zorphyCopyWithIdentical(responseURLWire, _sentinel)
          ? _value.responseURLWire
          : responseURLWire as Object?,
      responseType: _zorphyCopyWithIdentical(responseType, _sentinel)
          ? _value.responseType
          : responseType as String?,
      responseWire: _zorphyCopyWithIdentical(responseWire, _sentinel)
          ? _value.responseWire
          : responseWire as Object?,
      responseText: _zorphyCopyWithIdentical(responseText, _sentinel)
          ? _value.responseText
          : responseText as String?,
      responseXML: _zorphyCopyWithIdentical(responseXML, _sentinel)
          ? _value.responseXML
          : responseXML as String?,
      statusText: _zorphyCopyWithIdentical(statusText, _sentinel)
          ? _value.statusText
          : statusText as String?,
      responseHeadersWire:
          _zorphyCopyWithIdentical(responseHeadersWire, _sentinel)
          ? _value.responseHeadersWire
          : responseHeadersWire as Object?,
      eventWire: _zorphyCopyWithIdentical(eventWire, _sentinel)
          ? _value.eventWire
          : eventWire as Object?,
      actionWire: _zorphyCopyWithIdentical(actionWire, _sentinel)
          ? _value.actionWire
          : actionWire as Object?,
    );
  }
}

class AjaxRequestMockData {
  AjaxRequestMockData._();

  static AjaxRequest single({int seed = 0, int depth = 0}) {
    return AjaxRequest.fromTrusted(
      method: 'method-${seed}',
      isAsync: seed.isEven,
      user: 'user-${seed}',
      password: 'password-${seed}',
      withCredentials: seed.isEven,
      status: seed % 97 + 746,
      responseType: 'responsetype-${seed}',
      responseText: 'responsetext-${seed}',
      responseXML: 'responsexml-${seed}',
      statusText: 'statustext-${seed}',
    );
  }

  static AjaxRequest? maybeSingle({int seed = 0, int depth = 0}) {
    try {
      return single(seed: seed, depth: depth);
    } on UnsupportedError {
      return null;
    }
  }

  static List<AjaxRequest> list({int count = 10}) {
    return List<AjaxRequest>.generate(count, (index) => single(seed: index));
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

/// Typed lenses over [AjaxRequest] — one per writable field.
///
/// Compose with `then` to reach a nested value:
/// `AjaxRequest.lenses.<field>.then(<Nested>.lenses.<leaf>)`.
final class AjaxRequestLenses {
  const AjaxRequestLenses();

  ZorphyLens<AjaxRequest, Object?> get dataWire =>
      const ZorphyLens<AjaxRequest, Object?>(
        path: AjaxRequest.dataWirePointer,
        get: _getDataWire,
        set: _setDataWire,
      );

  static Object? _getDataWire(AjaxRequest root) => root.dataWire;

  static AjaxRequest _setDataWire(AjaxRequest root, Object? value) =>
      root.copyWith(dataWire: value);

  ZorphyLens<AjaxRequest, String?> get method =>
      const ZorphyLens<AjaxRequest, String?>(
        path: AjaxRequest.methodPointer,
        get: _getMethod,
        set: _setMethod,
      );

  static String? _getMethod(AjaxRequest root) => root.method;

  static AjaxRequest _setMethod(AjaxRequest root, String? value) =>
      root.copyWith(method: value);

  ZorphyLens<AjaxRequest, Object?> get urlWire =>
      const ZorphyLens<AjaxRequest, Object?>(
        path: AjaxRequest.urlWirePointer,
        get: _getUrlWire,
        set: _setUrlWire,
      );

  static Object? _getUrlWire(AjaxRequest root) => root.urlWire;

  static AjaxRequest _setUrlWire(AjaxRequest root, Object? value) =>
      root.copyWith(urlWire: value);

  ZorphyLens<AjaxRequest, bool?> get isAsync =>
      const ZorphyLens<AjaxRequest, bool?>(
        path: AjaxRequest.isAsyncPointer,
        get: _getIsAsync,
        set: _setIsAsync,
      );

  static bool? _getIsAsync(AjaxRequest root) => root.isAsync;

  static AjaxRequest _setIsAsync(AjaxRequest root, bool? value) =>
      root.copyWith(isAsync: value);

  ZorphyLens<AjaxRequest, String?> get user =>
      const ZorphyLens<AjaxRequest, String?>(
        path: AjaxRequest.userPointer,
        get: _getUser,
        set: _setUser,
      );

  static String? _getUser(AjaxRequest root) => root.user;

  static AjaxRequest _setUser(AjaxRequest root, String? value) =>
      root.copyWith(user: value);

  ZorphyLens<AjaxRequest, String?> get password =>
      const ZorphyLens<AjaxRequest, String?>(
        path: AjaxRequest.passwordPointer,
        get: _getPassword,
        set: _setPassword,
      );

  static String? _getPassword(AjaxRequest root) => root.password;

  static AjaxRequest _setPassword(AjaxRequest root, String? value) =>
      root.copyWith(password: value);

  ZorphyLens<AjaxRequest, bool?> get withCredentials =>
      const ZorphyLens<AjaxRequest, bool?>(
        path: AjaxRequest.withCredentialsPointer,
        get: _getWithCredentials,
        set: _setWithCredentials,
      );

  static bool? _getWithCredentials(AjaxRequest root) => root.withCredentials;

  static AjaxRequest _setWithCredentials(AjaxRequest root, bool? value) =>
      root.copyWith(withCredentials: value);

  ZorphyLens<AjaxRequest, Object?> get headersWire =>
      const ZorphyLens<AjaxRequest, Object?>(
        path: AjaxRequest.headersWirePointer,
        get: _getHeadersWire,
        set: _setHeadersWire,
      );

  static Object? _getHeadersWire(AjaxRequest root) => root.headersWire;

  static AjaxRequest _setHeadersWire(AjaxRequest root, Object? value) =>
      root.copyWith(headersWire: value);

  ZorphyLens<AjaxRequest, Object?> get readyStateWire =>
      const ZorphyLens<AjaxRequest, Object?>(
        path: AjaxRequest.readyStateWirePointer,
        get: _getReadyStateWire,
        set: _setReadyStateWire,
      );

  static Object? _getReadyStateWire(AjaxRequest root) => root.readyStateWire;

  static AjaxRequest _setReadyStateWire(AjaxRequest root, Object? value) =>
      root.copyWith(readyStateWire: value);

  ZorphyLens<AjaxRequest, int?> get status =>
      const ZorphyLens<AjaxRequest, int?>(
        path: AjaxRequest.statusPointer,
        get: _getStatus,
        set: _setStatus,
      );

  static int? _getStatus(AjaxRequest root) => root.status;

  static AjaxRequest _setStatus(AjaxRequest root, int? value) =>
      root.copyWith(status: value);

  ZorphyLens<AjaxRequest, Object?> get responseURLWire =>
      const ZorphyLens<AjaxRequest, Object?>(
        path: AjaxRequest.responseURLWirePointer,
        get: _getResponseURLWire,
        set: _setResponseURLWire,
      );

  static Object? _getResponseURLWire(AjaxRequest root) => root.responseURLWire;

  static AjaxRequest _setResponseURLWire(AjaxRequest root, Object? value) =>
      root.copyWith(responseURLWire: value);

  ZorphyLens<AjaxRequest, String?> get responseType =>
      const ZorphyLens<AjaxRequest, String?>(
        path: AjaxRequest.responseTypePointer,
        get: _getResponseType,
        set: _setResponseType,
      );

  static String? _getResponseType(AjaxRequest root) => root.responseType;

  static AjaxRequest _setResponseType(AjaxRequest root, String? value) =>
      root.copyWith(responseType: value);

  ZorphyLens<AjaxRequest, Object?> get responseWire =>
      const ZorphyLens<AjaxRequest, Object?>(
        path: AjaxRequest.responseWirePointer,
        get: _getResponseWire,
        set: _setResponseWire,
      );

  static Object? _getResponseWire(AjaxRequest root) => root.responseWire;

  static AjaxRequest _setResponseWire(AjaxRequest root, Object? value) =>
      root.copyWith(responseWire: value);

  ZorphyLens<AjaxRequest, String?> get responseText =>
      const ZorphyLens<AjaxRequest, String?>(
        path: AjaxRequest.responseTextPointer,
        get: _getResponseText,
        set: _setResponseText,
      );

  static String? _getResponseText(AjaxRequest root) => root.responseText;

  static AjaxRequest _setResponseText(AjaxRequest root, String? value) =>
      root.copyWith(responseText: value);

  ZorphyLens<AjaxRequest, String?> get responseXML =>
      const ZorphyLens<AjaxRequest, String?>(
        path: AjaxRequest.responseXMLPointer,
        get: _getResponseXML,
        set: _setResponseXML,
      );

  static String? _getResponseXML(AjaxRequest root) => root.responseXML;

  static AjaxRequest _setResponseXML(AjaxRequest root, String? value) =>
      root.copyWith(responseXML: value);

  ZorphyLens<AjaxRequest, String?> get statusText =>
      const ZorphyLens<AjaxRequest, String?>(
        path: AjaxRequest.statusTextPointer,
        get: _getStatusText,
        set: _setStatusText,
      );

  static String? _getStatusText(AjaxRequest root) => root.statusText;

  static AjaxRequest _setStatusText(AjaxRequest root, String? value) =>
      root.copyWith(statusText: value);

  ZorphyLens<AjaxRequest, Object?> get responseHeadersWire =>
      const ZorphyLens<AjaxRequest, Object?>(
        path: AjaxRequest.responseHeadersWirePointer,
        get: _getResponseHeadersWire,
        set: _setResponseHeadersWire,
      );

  static Object? _getResponseHeadersWire(AjaxRequest root) =>
      root.responseHeadersWire;

  static AjaxRequest _setResponseHeadersWire(AjaxRequest root, Object? value) =>
      root.copyWith(responseHeadersWire: value);

  ZorphyLens<AjaxRequest, Object?> get eventWire =>
      const ZorphyLens<AjaxRequest, Object?>(
        path: AjaxRequest.eventWirePointer,
        get: _getEventWire,
        set: _setEventWire,
      );

  static Object? _getEventWire(AjaxRequest root) => root.eventWire;

  static AjaxRequest _setEventWire(AjaxRequest root, Object? value) =>
      root.copyWith(eventWire: value);

  ZorphyLens<AjaxRequest, Object?> get actionWire =>
      const ZorphyLens<AjaxRequest, Object?>(
        path: AjaxRequest.actionWirePointer,
        get: _getActionWire,
        set: _setActionWire,
      );

  static Object? _getActionWire(AjaxRequest root) => root.actionWire;

  static AjaxRequest _setActionWire(AjaxRequest root, Object? value) =>
      root.copyWith(actionWire: value);
}

/// Typed field descriptors over [AjaxRequest] — one
/// `ZorphyField` per payload field, inherited fields
/// included (issue #247).
///
/// Query with the predicate methods, sort with `asc` /
/// `desc`, resolve wire pointers through
/// `AjaxRequestFields.all`.
abstract final class AjaxRequestFields {
  static const ZorphyField<AjaxRequest, Object?> dataWire =
      ZorphyField<AjaxRequest, Object?>(
        name: 'dataWire',
        jsonKey: 'data',
        pointer: AjaxRequest.dataWirePointer,
        wireName: 'data',
        get: _getDataWire,
        set: _setDataWire,
      );

  static const ZorphyField<AjaxRequest, String?> method =
      ZorphyField<AjaxRequest, String?>(
        name: 'method',
        jsonKey: 'method',
        pointer: AjaxRequest.methodPointer,
        get: _getMethod,
        set: _setMethod,
      );

  static const ZorphyField<AjaxRequest, Object?> urlWire =
      ZorphyField<AjaxRequest, Object?>(
        name: 'urlWire',
        jsonKey: 'url',
        pointer: AjaxRequest.urlWirePointer,
        wireName: 'url',
        get: _getUrlWire,
        set: _setUrlWire,
      );

  static const ZorphyField<AjaxRequest, bool?> isAsync =
      ZorphyField<AjaxRequest, bool?>(
        name: 'isAsync',
        jsonKey: 'isAsync',
        pointer: AjaxRequest.isAsyncPointer,
        get: _getIsAsync,
        set: _setIsAsync,
      );

  static const ZorphyField<AjaxRequest, String?> user =
      ZorphyField<AjaxRequest, String?>(
        name: 'user',
        jsonKey: 'user',
        pointer: AjaxRequest.userPointer,
        get: _getUser,
        set: _setUser,
      );

  static const ZorphyField<AjaxRequest, String?> password =
      ZorphyField<AjaxRequest, String?>(
        name: 'password',
        jsonKey: 'password',
        pointer: AjaxRequest.passwordPointer,
        get: _getPassword,
        set: _setPassword,
      );

  static const ZorphyField<AjaxRequest, bool?> withCredentials =
      ZorphyField<AjaxRequest, bool?>(
        name: 'withCredentials',
        jsonKey: 'withCredentials',
        pointer: AjaxRequest.withCredentialsPointer,
        get: _getWithCredentials,
        set: _setWithCredentials,
      );

  static const ZorphyField<AjaxRequest, Object?> headersWire =
      ZorphyField<AjaxRequest, Object?>(
        name: 'headersWire',
        jsonKey: 'headers',
        pointer: AjaxRequest.headersWirePointer,
        wireName: 'headers',
        get: _getHeadersWire,
        set: _setHeadersWire,
      );

  static const ZorphyField<AjaxRequest, Object?> readyStateWire =
      ZorphyField<AjaxRequest, Object?>(
        name: 'readyStateWire',
        jsonKey: 'readyState',
        pointer: AjaxRequest.readyStateWirePointer,
        wireName: 'readyState',
        get: _getReadyStateWire,
        set: _setReadyStateWire,
      );

  static const ZorphyField<AjaxRequest, int?> status =
      ZorphyField<AjaxRequest, int?>(
        name: 'status',
        jsonKey: 'status',
        pointer: AjaxRequest.statusPointer,
        get: _getStatus,
        set: _setStatus,
      );

  static const ZorphyField<AjaxRequest, Object?> responseURLWire =
      ZorphyField<AjaxRequest, Object?>(
        name: 'responseURLWire',
        jsonKey: 'responseURL',
        pointer: AjaxRequest.responseURLWirePointer,
        wireName: 'responseURL',
        get: _getResponseURLWire,
        set: _setResponseURLWire,
      );

  static const ZorphyField<AjaxRequest, String?> responseType =
      ZorphyField<AjaxRequest, String?>(
        name: 'responseType',
        jsonKey: 'responseType',
        pointer: AjaxRequest.responseTypePointer,
        get: _getResponseType,
        set: _setResponseType,
      );

  static const ZorphyField<AjaxRequest, Object?> responseWire =
      ZorphyField<AjaxRequest, Object?>(
        name: 'responseWire',
        jsonKey: 'response',
        pointer: AjaxRequest.responseWirePointer,
        wireName: 'response',
        get: _getResponseWire,
        set: _setResponseWire,
      );

  static const ZorphyField<AjaxRequest, String?> responseText =
      ZorphyField<AjaxRequest, String?>(
        name: 'responseText',
        jsonKey: 'responseText',
        pointer: AjaxRequest.responseTextPointer,
        get: _getResponseText,
        set: _setResponseText,
      );

  static const ZorphyField<AjaxRequest, String?> responseXML =
      ZorphyField<AjaxRequest, String?>(
        name: 'responseXML',
        jsonKey: 'responseXML',
        pointer: AjaxRequest.responseXMLPointer,
        get: _getResponseXML,
        set: _setResponseXML,
      );

  static const ZorphyField<AjaxRequest, String?> statusText =
      ZorphyField<AjaxRequest, String?>(
        name: 'statusText',
        jsonKey: 'statusText',
        pointer: AjaxRequest.statusTextPointer,
        get: _getStatusText,
        set: _setStatusText,
      );

  static const ZorphyField<AjaxRequest, Object?> responseHeadersWire =
      ZorphyField<AjaxRequest, Object?>(
        name: 'responseHeadersWire',
        jsonKey: 'responseHeaders',
        pointer: AjaxRequest.responseHeadersWirePointer,
        wireName: 'responseHeaders',
        get: _getResponseHeadersWire,
        set: _setResponseHeadersWire,
      );

  static const ZorphyField<AjaxRequest, Object?> eventWire =
      ZorphyField<AjaxRequest, Object?>(
        name: 'eventWire',
        jsonKey: 'event',
        pointer: AjaxRequest.eventWirePointer,
        wireName: 'event',
        get: _getEventWire,
        set: _setEventWire,
      );

  static const ZorphyField<AjaxRequest, Object?> actionWire =
      ZorphyField<AjaxRequest, Object?>(
        name: 'actionWire',
        jsonKey: 'action',
        pointer: AjaxRequest.actionWirePointer,
        wireName: 'action',
        get: _getActionWire,
        set: _setActionWire,
      );

  static final List<ZorphyField<AjaxRequest, Object?>> all = List.unmodifiable([
    dataWire.asObject,
    method.asObject,
    urlWire.asObject,
    isAsync.asObject,
    user.asObject,
    password.asObject,
    withCredentials.asObject,
    headersWire.asObject,
    readyStateWire.asObject,
    status.asObject,
    responseURLWire.asObject,
    responseType.asObject,
    responseWire.asObject,
    responseText.asObject,
    responseXML.asObject,
    statusText.asObject,
    responseHeadersWire.asObject,
    eventWire.asObject,
    actionWire.asObject,
  ]);

  static Object? _getDataWire(AjaxRequest root) => root.dataWire;

  static AjaxRequest _setDataWire(AjaxRequest root, Object? value) =>
      root.copyWith(dataWire: value);

  static String? _getMethod(AjaxRequest root) => root.method;

  static AjaxRequest _setMethod(AjaxRequest root, String? value) =>
      root.copyWith(method: value);

  static Object? _getUrlWire(AjaxRequest root) => root.urlWire;

  static AjaxRequest _setUrlWire(AjaxRequest root, Object? value) =>
      root.copyWith(urlWire: value);

  static bool? _getIsAsync(AjaxRequest root) => root.isAsync;

  static AjaxRequest _setIsAsync(AjaxRequest root, bool? value) =>
      root.copyWith(isAsync: value);

  static String? _getUser(AjaxRequest root) => root.user;

  static AjaxRequest _setUser(AjaxRequest root, String? value) =>
      root.copyWith(user: value);

  static String? _getPassword(AjaxRequest root) => root.password;

  static AjaxRequest _setPassword(AjaxRequest root, String? value) =>
      root.copyWith(password: value);

  static bool? _getWithCredentials(AjaxRequest root) => root.withCredentials;

  static AjaxRequest _setWithCredentials(AjaxRequest root, bool? value) =>
      root.copyWith(withCredentials: value);

  static Object? _getHeadersWire(AjaxRequest root) => root.headersWire;

  static AjaxRequest _setHeadersWire(AjaxRequest root, Object? value) =>
      root.copyWith(headersWire: value);

  static Object? _getReadyStateWire(AjaxRequest root) => root.readyStateWire;

  static AjaxRequest _setReadyStateWire(AjaxRequest root, Object? value) =>
      root.copyWith(readyStateWire: value);

  static int? _getStatus(AjaxRequest root) => root.status;

  static AjaxRequest _setStatus(AjaxRequest root, int? value) =>
      root.copyWith(status: value);

  static Object? _getResponseURLWire(AjaxRequest root) => root.responseURLWire;

  static AjaxRequest _setResponseURLWire(AjaxRequest root, Object? value) =>
      root.copyWith(responseURLWire: value);

  static String? _getResponseType(AjaxRequest root) => root.responseType;

  static AjaxRequest _setResponseType(AjaxRequest root, String? value) =>
      root.copyWith(responseType: value);

  static Object? _getResponseWire(AjaxRequest root) => root.responseWire;

  static AjaxRequest _setResponseWire(AjaxRequest root, Object? value) =>
      root.copyWith(responseWire: value);

  static String? _getResponseText(AjaxRequest root) => root.responseText;

  static AjaxRequest _setResponseText(AjaxRequest root, String? value) =>
      root.copyWith(responseText: value);

  static String? _getResponseXML(AjaxRequest root) => root.responseXML;

  static AjaxRequest _setResponseXML(AjaxRequest root, String? value) =>
      root.copyWith(responseXML: value);

  static String? _getStatusText(AjaxRequest root) => root.statusText;

  static AjaxRequest _setStatusText(AjaxRequest root, String? value) =>
      root.copyWith(statusText: value);

  static Object? _getResponseHeadersWire(AjaxRequest root) =>
      root.responseHeadersWire;

  static AjaxRequest _setResponseHeadersWire(AjaxRequest root, Object? value) =>
      root.copyWith(responseHeadersWire: value);

  static Object? _getEventWire(AjaxRequest root) => root.eventWire;

  static AjaxRequest _setEventWire(AjaxRequest root, Object? value) =>
      root.copyWith(eventWire: value);

  static Object? _getActionWire(AjaxRequest root) => root.actionWire;

  static AjaxRequest _setActionWire(AjaxRequest root, Object? value) =>
      root.copyWith(actionWire: value);
}
