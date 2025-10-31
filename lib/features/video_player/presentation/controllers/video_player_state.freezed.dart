// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'video_player_state.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$VideoPlayerState {
  bool get isPlaying;
  bool get isLoading;
  bool get isFullscreen;
  double get currentPosition;
  double get duration;
  double get playbackSpeed;
  bool get isMuted;
  double get volume;
  String? get errorMessage;

  /// Create a copy of VideoPlayerState
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @pragma('vm:prefer-inline')
  $VideoPlayerStateCopyWith<VideoPlayerState> get copyWith =>
      _$VideoPlayerStateCopyWithImpl<VideoPlayerState>(
          this as VideoPlayerState, _$identity);

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is VideoPlayerState &&
            (identical(other.isPlaying, isPlaying) ||
                other.isPlaying == isPlaying) &&
            (identical(other.isLoading, isLoading) ||
                other.isLoading == isLoading) &&
            (identical(other.isFullscreen, isFullscreen) ||
                other.isFullscreen == isFullscreen) &&
            (identical(other.currentPosition, currentPosition) ||
                other.currentPosition == currentPosition) &&
            (identical(other.duration, duration) ||
                other.duration == duration) &&
            (identical(other.playbackSpeed, playbackSpeed) ||
                other.playbackSpeed == playbackSpeed) &&
            (identical(other.isMuted, isMuted) || other.isMuted == isMuted) &&
            (identical(other.volume, volume) || other.volume == volume) &&
            (identical(other.errorMessage, errorMessage) ||
                other.errorMessage == errorMessage));
  }

  @override
  int get hashCode => Object.hash(
      runtimeType,
      isPlaying,
      isLoading,
      isFullscreen,
      currentPosition,
      duration,
      playbackSpeed,
      isMuted,
      volume,
      errorMessage);

  @override
  String toString() {
    return 'VideoPlayerState(isPlaying: $isPlaying, isLoading: $isLoading, isFullscreen: $isFullscreen, currentPosition: $currentPosition, duration: $duration, playbackSpeed: $playbackSpeed, isMuted: $isMuted, volume: $volume, errorMessage: $errorMessage)';
  }
}

/// @nodoc
abstract mixin class $VideoPlayerStateCopyWith<$Res> {
  factory $VideoPlayerStateCopyWith(
          VideoPlayerState value, $Res Function(VideoPlayerState) _then) =
      _$VideoPlayerStateCopyWithImpl;
  @useResult
  $Res call(
      {bool isPlaying,
      bool isLoading,
      bool isFullscreen,
      double currentPosition,
      double duration,
      double playbackSpeed,
      bool isMuted,
      double volume,
      String? errorMessage});
}

/// @nodoc
class _$VideoPlayerStateCopyWithImpl<$Res>
    implements $VideoPlayerStateCopyWith<$Res> {
  _$VideoPlayerStateCopyWithImpl(this._self, this._then);

  final VideoPlayerState _self;
  final $Res Function(VideoPlayerState) _then;

  /// Create a copy of VideoPlayerState
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? isPlaying = null,
    Object? isLoading = null,
    Object? isFullscreen = null,
    Object? currentPosition = null,
    Object? duration = null,
    Object? playbackSpeed = null,
    Object? isMuted = null,
    Object? volume = null,
    Object? errorMessage = freezed,
  }) {
    return _then(_self.copyWith(
      isPlaying: null == isPlaying
          ? _self.isPlaying
          : isPlaying // ignore: cast_nullable_to_non_nullable
              as bool,
      isLoading: null == isLoading
          ? _self.isLoading
          : isLoading // ignore: cast_nullable_to_non_nullable
              as bool,
      isFullscreen: null == isFullscreen
          ? _self.isFullscreen
          : isFullscreen // ignore: cast_nullable_to_non_nullable
              as bool,
      currentPosition: null == currentPosition
          ? _self.currentPosition
          : currentPosition // ignore: cast_nullable_to_non_nullable
              as double,
      duration: null == duration
          ? _self.duration
          : duration // ignore: cast_nullable_to_non_nullable
              as double,
      playbackSpeed: null == playbackSpeed
          ? _self.playbackSpeed
          : playbackSpeed // ignore: cast_nullable_to_non_nullable
              as double,
      isMuted: null == isMuted
          ? _self.isMuted
          : isMuted // ignore: cast_nullable_to_non_nullable
              as bool,
      volume: null == volume
          ? _self.volume
          : volume // ignore: cast_nullable_to_non_nullable
              as double,
      errorMessage: freezed == errorMessage
          ? _self.errorMessage
          : errorMessage // ignore: cast_nullable_to_non_nullable
              as String?,
    ));
  }
}

/// Adds pattern-matching-related methods to [VideoPlayerState].
extension VideoPlayerStatePatterns on VideoPlayerState {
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
    TResult Function(_VideoPlayerState value)? $default, {
    required TResult orElse(),
  }) {
    final _that = this;
    switch (_that) {
      case _VideoPlayerState() when $default != null:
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
    TResult Function(_VideoPlayerState value) $default,
  ) {
    final _that = this;
    switch (_that) {
      case _VideoPlayerState():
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
    TResult? Function(_VideoPlayerState value)? $default,
  ) {
    final _that = this;
    switch (_that) {
      case _VideoPlayerState() when $default != null:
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
    TResult Function(
            bool isPlaying,
            bool isLoading,
            bool isFullscreen,
            double currentPosition,
            double duration,
            double playbackSpeed,
            bool isMuted,
            double volume,
            String? errorMessage)?
        $default, {
    required TResult orElse(),
  }) {
    final _that = this;
    switch (_that) {
      case _VideoPlayerState() when $default != null:
        return $default(
            _that.isPlaying,
            _that.isLoading,
            _that.isFullscreen,
            _that.currentPosition,
            _that.duration,
            _that.playbackSpeed,
            _that.isMuted,
            _that.volume,
            _that.errorMessage);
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
    TResult Function(
            bool isPlaying,
            bool isLoading,
            bool isFullscreen,
            double currentPosition,
            double duration,
            double playbackSpeed,
            bool isMuted,
            double volume,
            String? errorMessage)
        $default,
  ) {
    final _that = this;
    switch (_that) {
      case _VideoPlayerState():
        return $default(
            _that.isPlaying,
            _that.isLoading,
            _that.isFullscreen,
            _that.currentPosition,
            _that.duration,
            _that.playbackSpeed,
            _that.isMuted,
            _that.volume,
            _that.errorMessage);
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
    TResult? Function(
            bool isPlaying,
            bool isLoading,
            bool isFullscreen,
            double currentPosition,
            double duration,
            double playbackSpeed,
            bool isMuted,
            double volume,
            String? errorMessage)?
        $default,
  ) {
    final _that = this;
    switch (_that) {
      case _VideoPlayerState() when $default != null:
        return $default(
            _that.isPlaying,
            _that.isLoading,
            _that.isFullscreen,
            _that.currentPosition,
            _that.duration,
            _that.playbackSpeed,
            _that.isMuted,
            _that.volume,
            _that.errorMessage);
      case _:
        return null;
    }
  }
}

/// @nodoc

class _VideoPlayerState implements VideoPlayerState {
  const _VideoPlayerState(
      {this.isPlaying = false,
      this.isLoading = false,
      this.isFullscreen = false,
      this.currentPosition = 0.0,
      this.duration = 0.0,
      this.playbackSpeed = 1.0,
      this.isMuted = false,
      this.volume = 1.0,
      this.errorMessage});

  @override
  @JsonKey()
  final bool isPlaying;
  @override
  @JsonKey()
  final bool isLoading;
  @override
  @JsonKey()
  final bool isFullscreen;
  @override
  @JsonKey()
  final double currentPosition;
  @override
  @JsonKey()
  final double duration;
  @override
  @JsonKey()
  final double playbackSpeed;
  @override
  @JsonKey()
  final bool isMuted;
  @override
  @JsonKey()
  final double volume;
  @override
  final String? errorMessage;

  /// Create a copy of VideoPlayerState
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  @pragma('vm:prefer-inline')
  _$VideoPlayerStateCopyWith<_VideoPlayerState> get copyWith =>
      __$VideoPlayerStateCopyWithImpl<_VideoPlayerState>(this, _$identity);

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _VideoPlayerState &&
            (identical(other.isPlaying, isPlaying) ||
                other.isPlaying == isPlaying) &&
            (identical(other.isLoading, isLoading) ||
                other.isLoading == isLoading) &&
            (identical(other.isFullscreen, isFullscreen) ||
                other.isFullscreen == isFullscreen) &&
            (identical(other.currentPosition, currentPosition) ||
                other.currentPosition == currentPosition) &&
            (identical(other.duration, duration) ||
                other.duration == duration) &&
            (identical(other.playbackSpeed, playbackSpeed) ||
                other.playbackSpeed == playbackSpeed) &&
            (identical(other.isMuted, isMuted) || other.isMuted == isMuted) &&
            (identical(other.volume, volume) || other.volume == volume) &&
            (identical(other.errorMessage, errorMessage) ||
                other.errorMessage == errorMessage));
  }

  @override
  int get hashCode => Object.hash(
      runtimeType,
      isPlaying,
      isLoading,
      isFullscreen,
      currentPosition,
      duration,
      playbackSpeed,
      isMuted,
      volume,
      errorMessage);

  @override
  String toString() {
    return 'VideoPlayerState(isPlaying: $isPlaying, isLoading: $isLoading, isFullscreen: $isFullscreen, currentPosition: $currentPosition, duration: $duration, playbackSpeed: $playbackSpeed, isMuted: $isMuted, volume: $volume, errorMessage: $errorMessage)';
  }
}

/// @nodoc
abstract mixin class _$VideoPlayerStateCopyWith<$Res>
    implements $VideoPlayerStateCopyWith<$Res> {
  factory _$VideoPlayerStateCopyWith(
          _VideoPlayerState value, $Res Function(_VideoPlayerState) _then) =
      __$VideoPlayerStateCopyWithImpl;
  @override
  @useResult
  $Res call(
      {bool isPlaying,
      bool isLoading,
      bool isFullscreen,
      double currentPosition,
      double duration,
      double playbackSpeed,
      bool isMuted,
      double volume,
      String? errorMessage});
}

/// @nodoc
class __$VideoPlayerStateCopyWithImpl<$Res>
    implements _$VideoPlayerStateCopyWith<$Res> {
  __$VideoPlayerStateCopyWithImpl(this._self, this._then);

  final _VideoPlayerState _self;
  final $Res Function(_VideoPlayerState) _then;

  /// Create a copy of VideoPlayerState
  /// with the given fields replaced by the non-null parameter values.
  @override
  @pragma('vm:prefer-inline')
  $Res call({
    Object? isPlaying = null,
    Object? isLoading = null,
    Object? isFullscreen = null,
    Object? currentPosition = null,
    Object? duration = null,
    Object? playbackSpeed = null,
    Object? isMuted = null,
    Object? volume = null,
    Object? errorMessage = freezed,
  }) {
    return _then(_VideoPlayerState(
      isPlaying: null == isPlaying
          ? _self.isPlaying
          : isPlaying // ignore: cast_nullable_to_non_nullable
              as bool,
      isLoading: null == isLoading
          ? _self.isLoading
          : isLoading // ignore: cast_nullable_to_non_nullable
              as bool,
      isFullscreen: null == isFullscreen
          ? _self.isFullscreen
          : isFullscreen // ignore: cast_nullable_to_non_nullable
              as bool,
      currentPosition: null == currentPosition
          ? _self.currentPosition
          : currentPosition // ignore: cast_nullable_to_non_nullable
              as double,
      duration: null == duration
          ? _self.duration
          : duration // ignore: cast_nullable_to_non_nullable
              as double,
      playbackSpeed: null == playbackSpeed
          ? _self.playbackSpeed
          : playbackSpeed // ignore: cast_nullable_to_non_nullable
              as double,
      isMuted: null == isMuted
          ? _self.isMuted
          : isMuted // ignore: cast_nullable_to_non_nullable
              as bool,
      volume: null == volume
          ? _self.volume
          : volume // ignore: cast_nullable_to_non_nullable
              as double,
      errorMessage: freezed == errorMessage
          ? _self.errorMessage
          : errorMessage // ignore: cast_nullable_to_non_nullable
              as String?,
    ));
  }
}

// dart format on
