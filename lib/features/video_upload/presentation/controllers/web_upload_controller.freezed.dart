// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'web_upload_controller.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$WebUploadState {
  bool get isServerRunning;
  int get serverPort;
  String get serverUrl;
  String get errorMessage;
  bool get isLoading;

  /// Create a copy of WebUploadState
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @pragma('vm:prefer-inline')
  $WebUploadStateCopyWith<WebUploadState> get copyWith =>
      _$WebUploadStateCopyWithImpl<WebUploadState>(
          this as WebUploadState, _$identity);

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is WebUploadState &&
            (identical(other.isServerRunning, isServerRunning) ||
                other.isServerRunning == isServerRunning) &&
            (identical(other.serverPort, serverPort) ||
                other.serverPort == serverPort) &&
            (identical(other.serverUrl, serverUrl) ||
                other.serverUrl == serverUrl) &&
            (identical(other.errorMessage, errorMessage) ||
                other.errorMessage == errorMessage) &&
            (identical(other.isLoading, isLoading) ||
                other.isLoading == isLoading));
  }

  @override
  int get hashCode => Object.hash(runtimeType, isServerRunning, serverPort,
      serverUrl, errorMessage, isLoading);

  @override
  String toString() {
    return 'WebUploadState(isServerRunning: $isServerRunning, serverPort: $serverPort, serverUrl: $serverUrl, errorMessage: $errorMessage, isLoading: $isLoading)';
  }
}

/// @nodoc
abstract mixin class $WebUploadStateCopyWith<$Res> {
  factory $WebUploadStateCopyWith(
          WebUploadState value, $Res Function(WebUploadState) _then) =
      _$WebUploadStateCopyWithImpl;
  @useResult
  $Res call(
      {bool isServerRunning,
      int serverPort,
      String serverUrl,
      String errorMessage,
      bool isLoading});
}

/// @nodoc
class _$WebUploadStateCopyWithImpl<$Res>
    implements $WebUploadStateCopyWith<$Res> {
  _$WebUploadStateCopyWithImpl(this._self, this._then);

  final WebUploadState _self;
  final $Res Function(WebUploadState) _then;

  /// Create a copy of WebUploadState
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? isServerRunning = null,
    Object? serverPort = null,
    Object? serverUrl = null,
    Object? errorMessage = null,
    Object? isLoading = null,
  }) {
    return _then(_self.copyWith(
      isServerRunning: null == isServerRunning
          ? _self.isServerRunning
          : isServerRunning // ignore: cast_nullable_to_non_nullable
              as bool,
      serverPort: null == serverPort
          ? _self.serverPort
          : serverPort // ignore: cast_nullable_to_non_nullable
              as int,
      serverUrl: null == serverUrl
          ? _self.serverUrl
          : serverUrl // ignore: cast_nullable_to_non_nullable
              as String,
      errorMessage: null == errorMessage
          ? _self.errorMessage
          : errorMessage // ignore: cast_nullable_to_non_nullable
              as String,
      isLoading: null == isLoading
          ? _self.isLoading
          : isLoading // ignore: cast_nullable_to_non_nullable
              as bool,
    ));
  }
}

/// Adds pattern-matching-related methods to [WebUploadState].
extension WebUploadStatePatterns on WebUploadState {
  /// A variant of `map` that fallback to returning `orElse`.
  ///
  /// It is equivalent to doing:
  /// ```dart
  /// switch (sealedClass) {
  ///   case final Subclass value:
  ///     return ...;
  ///   case _:
  ///     return orElse();
  /// }
  /// ```

  @optionalTypeArgs
  TResult maybeMap<TResult extends Object?>(
    TResult Function(_WebUploadState value)? $default, {
    required TResult orElse(),
  }) {
    final _that = this;
    switch (_that) {
      case _WebUploadState() when $default != null:
        return $default(_that);
      case _:
        return orElse();
    }
  }

  /// A `switch`-like method, using callbacks.
  ///
  /// Callbacks receives the raw object, upcasted.
  /// It is equivalent to doing:
  /// ```dart
  /// switch (sealedClass) {
  ///   case final Subclass value:
  ///     return ...;
  ///   case final Subclass2 value:
  ///     return ...;
  /// }
  /// ```

  @optionalTypeArgs
  TResult map<TResult extends Object?>(
    TResult Function(_WebUploadState value) $default,
  ) {
    final _that = this;
    switch (_that) {
      case _WebUploadState():
        return $default(_that);
      case _:
        throw StateError('Unexpected subclass');
    }
  }

  /// A variant of `map` that fallback to returning `null`.
  ///
  /// It is equivalent to doing:
  /// ```dart
  /// switch (sealedClass) {
  ///   case final Subclass value:
  ///     return ...;
  ///   case _:
  ///     return null;
  /// }
  /// ```

  @optionalTypeArgs
  TResult? mapOrNull<TResult extends Object?>(
    TResult? Function(_WebUploadState value)? $default,
  ) {
    final _that = this;
    switch (_that) {
      case _WebUploadState() when $default != null:
        return $default(_that);
      case _:
        return null;
    }
  }

  /// A variant of `when` that fallback to an `orElse` callback.
  ///
  /// It is equivalent to doing:
  /// ```dart
  /// switch (sealedClass) {
  ///   case Subclass(:final field):
  ///     return ...;
  ///   case _:
  ///     return orElse();
  /// }
  /// ```

  @optionalTypeArgs
  TResult maybeWhen<TResult extends Object?>(
    TResult Function(bool isServerRunning, int serverPort, String serverUrl,
            String errorMessage, bool isLoading)?
        $default, {
    required TResult orElse(),
  }) {
    final _that = this;
    switch (_that) {
      case _WebUploadState() when $default != null:
        return $default(_that.isServerRunning, _that.serverPort,
            _that.serverUrl, _that.errorMessage, _that.isLoading);
      case _:
        return orElse();
    }
  }

  /// A `switch`-like method, using callbacks.
  ///
  /// As opposed to `map`, this offers destructuring.
  /// It is equivalent to doing:
  /// ```dart
  /// switch (sealedClass) {
  ///   case Subclass(:final field):
  ///     return ...;
  ///   case Subclass2(:final field2):
  ///     return ...;
  /// }
  /// ```

  @optionalTypeArgs
  TResult when<TResult extends Object?>(
    TResult Function(bool isServerRunning, int serverPort, String serverUrl,
            String errorMessage, bool isLoading)
        $default,
  ) {
    final _that = this;
    switch (_that) {
      case _WebUploadState():
        return $default(_that.isServerRunning, _that.serverPort,
            _that.serverUrl, _that.errorMessage, _that.isLoading);
      case _:
        throw StateError('Unexpected subclass');
    }
  }

  /// A variant of `when` that fallback to returning `null`
  ///
  /// It is equivalent to doing:
  /// ```dart
  /// switch (sealedClass) {
  ///   case Subclass(:final field):
  ///     return ...;
  ///   case _:
  ///     return null;
  /// }
  /// ```

  @optionalTypeArgs
  TResult? whenOrNull<TResult extends Object?>(
    TResult? Function(bool isServerRunning, int serverPort, String serverUrl,
            String errorMessage, bool isLoading)?
        $default,
  ) {
    final _that = this;
    switch (_that) {
      case _WebUploadState() when $default != null:
        return $default(_that.isServerRunning, _that.serverPort,
            _that.serverUrl, _that.errorMessage, _that.isLoading);
      case _:
        return null;
    }
  }
}

/// @nodoc

class _WebUploadState implements WebUploadState {
  const _WebUploadState(
      {this.isServerRunning = false,
      this.serverPort = 8080,
      this.serverUrl = '',
      this.errorMessage = '',
      this.isLoading = false});

  @override
  @JsonKey()
  final bool isServerRunning;
  @override
  @JsonKey()
  final int serverPort;
  @override
  @JsonKey()
  final String serverUrl;
  @override
  @JsonKey()
  final String errorMessage;
  @override
  @JsonKey()
  final bool isLoading;

  /// Create a copy of WebUploadState
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  @pragma('vm:prefer-inline')
  _$WebUploadStateCopyWith<_WebUploadState> get copyWith =>
      __$WebUploadStateCopyWithImpl<_WebUploadState>(this, _$identity);

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _WebUploadState &&
            (identical(other.isServerRunning, isServerRunning) ||
                other.isServerRunning == isServerRunning) &&
            (identical(other.serverPort, serverPort) ||
                other.serverPort == serverPort) &&
            (identical(other.serverUrl, serverUrl) ||
                other.serverUrl == serverUrl) &&
            (identical(other.errorMessage, errorMessage) ||
                other.errorMessage == errorMessage) &&
            (identical(other.isLoading, isLoading) ||
                other.isLoading == isLoading));
  }

  @override
  int get hashCode => Object.hash(runtimeType, isServerRunning, serverPort,
      serverUrl, errorMessage, isLoading);

  @override
  String toString() {
    return 'WebUploadState(isServerRunning: $isServerRunning, serverPort: $serverPort, serverUrl: $serverUrl, errorMessage: $errorMessage, isLoading: $isLoading)';
  }
}

/// @nodoc
abstract mixin class _$WebUploadStateCopyWith<$Res>
    implements $WebUploadStateCopyWith<$Res> {
  factory _$WebUploadStateCopyWith(
          _WebUploadState value, $Res Function(_WebUploadState) _then) =
      __$WebUploadStateCopyWithImpl;
  @override
  @useResult
  $Res call(
      {bool isServerRunning,
      int serverPort,
      String serverUrl,
      String errorMessage,
      bool isLoading});
}

/// @nodoc
class __$WebUploadStateCopyWithImpl<$Res>
    implements _$WebUploadStateCopyWith<$Res> {
  __$WebUploadStateCopyWithImpl(this._self, this._then);

  final _WebUploadState _self;
  final $Res Function(_WebUploadState) _then;

  /// Create a copy of WebUploadState
  /// with the given fields replaced by the non-null parameter values.
  @override
  @pragma('vm:prefer-inline')
  $Res call({
    Object? isServerRunning = null,
    Object? serverPort = null,
    Object? serverUrl = null,
    Object? errorMessage = null,
    Object? isLoading = null,
  }) {
    return _then(_WebUploadState(
      isServerRunning: null == isServerRunning
          ? _self.isServerRunning
          : isServerRunning // ignore: cast_nullable_to_non_nullable
              as bool,
      serverPort: null == serverPort
          ? _self.serverPort
          : serverPort // ignore: cast_nullable_to_non_nullable
              as int,
      serverUrl: null == serverUrl
          ? _self.serverUrl
          : serverUrl // ignore: cast_nullable_to_non_nullable
              as String,
      errorMessage: null == errorMessage
          ? _self.errorMessage
          : errorMessage // ignore: cast_nullable_to_non_nullable
              as String,
      isLoading: null == isLoading
          ? _self.isLoading
          : isLoading // ignore: cast_nullable_to_non_nullable
              as bool,
    ));
  }
}

// dart format on
