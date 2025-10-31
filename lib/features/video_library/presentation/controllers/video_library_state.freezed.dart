// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'video_library_state.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$VideoLibraryState {
  List<Video> get videos;
  List<Folder> get folders;
  List<Video> get favoriteVideos;
  bool get isLoading;
  bool get isGridView;
  String get searchQuery;
  VideoSortOption get sortOption;
  String? get errorMessage;

  /// Create a copy of VideoLibraryState
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @pragma('vm:prefer-inline')
  $VideoLibraryStateCopyWith<VideoLibraryState> get copyWith =>
      _$VideoLibraryStateCopyWithImpl<VideoLibraryState>(
          this as VideoLibraryState, _$identity);

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is VideoLibraryState &&
            const DeepCollectionEquality().equals(other.videos, videos) &&
            const DeepCollectionEquality().equals(other.folders, folders) &&
            const DeepCollectionEquality()
                .equals(other.favoriteVideos, favoriteVideos) &&
            (identical(other.isLoading, isLoading) ||
                other.isLoading == isLoading) &&
            (identical(other.isGridView, isGridView) ||
                other.isGridView == isGridView) &&
            (identical(other.searchQuery, searchQuery) ||
                other.searchQuery == searchQuery) &&
            (identical(other.sortOption, sortOption) ||
                other.sortOption == sortOption) &&
            (identical(other.errorMessage, errorMessage) ||
                other.errorMessage == errorMessage));
  }

  @override
  int get hashCode => Object.hash(
      runtimeType,
      const DeepCollectionEquality().hash(videos),
      const DeepCollectionEquality().hash(folders),
      const DeepCollectionEquality().hash(favoriteVideos),
      isLoading,
      isGridView,
      searchQuery,
      sortOption,
      errorMessage);

  @override
  String toString() {
    return 'VideoLibraryState(videos: $videos, folders: $folders, favoriteVideos: $favoriteVideos, isLoading: $isLoading, isGridView: $isGridView, searchQuery: $searchQuery, sortOption: $sortOption, errorMessage: $errorMessage)';
  }
}

/// @nodoc
abstract mixin class $VideoLibraryStateCopyWith<$Res> {
  factory $VideoLibraryStateCopyWith(
          VideoLibraryState value, $Res Function(VideoLibraryState) _then) =
      _$VideoLibraryStateCopyWithImpl;
  @useResult
  $Res call(
      {List<Video> videos,
      List<Folder> folders,
      List<Video> favoriteVideos,
      bool isLoading,
      bool isGridView,
      String searchQuery,
      VideoSortOption sortOption,
      String? errorMessage});
}

/// @nodoc
class _$VideoLibraryStateCopyWithImpl<$Res>
    implements $VideoLibraryStateCopyWith<$Res> {
  _$VideoLibraryStateCopyWithImpl(this._self, this._then);

  final VideoLibraryState _self;
  final $Res Function(VideoLibraryState) _then;

  /// Create a copy of VideoLibraryState
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? videos = null,
    Object? folders = null,
    Object? favoriteVideos = null,
    Object? isLoading = null,
    Object? isGridView = null,
    Object? searchQuery = null,
    Object? sortOption = null,
    Object? errorMessage = freezed,
  }) {
    return _then(_self.copyWith(
      videos: null == videos
          ? _self.videos
          : videos // ignore: cast_nullable_to_non_nullable
              as List<Video>,
      folders: null == folders
          ? _self.folders
          : folders // ignore: cast_nullable_to_non_nullable
              as List<Folder>,
      favoriteVideos: null == favoriteVideos
          ? _self.favoriteVideos
          : favoriteVideos // ignore: cast_nullable_to_non_nullable
              as List<Video>,
      isLoading: null == isLoading
          ? _self.isLoading
          : isLoading // ignore: cast_nullable_to_non_nullable
              as bool,
      isGridView: null == isGridView
          ? _self.isGridView
          : isGridView // ignore: cast_nullable_to_non_nullable
              as bool,
      searchQuery: null == searchQuery
          ? _self.searchQuery
          : searchQuery // ignore: cast_nullable_to_non_nullable
              as String,
      sortOption: null == sortOption
          ? _self.sortOption
          : sortOption // ignore: cast_nullable_to_non_nullable
              as VideoSortOption,
      errorMessage: freezed == errorMessage
          ? _self.errorMessage
          : errorMessage // ignore: cast_nullable_to_non_nullable
              as String?,
    ));
  }
}

/// Adds pattern-matching-related methods to [VideoLibraryState].
extension VideoLibraryStatePatterns on VideoLibraryState {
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
    TResult Function(_VideoLibraryState value)? $default, {
    required TResult orElse(),
  }) {
    final _that = this;
    switch (_that) {
      case _VideoLibraryState() when $default != null:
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
    TResult Function(_VideoLibraryState value) $default,
  ) {
    final _that = this;
    switch (_that) {
      case _VideoLibraryState():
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
    TResult? Function(_VideoLibraryState value)? $default,
  ) {
    final _that = this;
    switch (_that) {
      case _VideoLibraryState() when $default != null:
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
            List<Video> videos,
            List<Folder> folders,
            List<Video> favoriteVideos,
            bool isLoading,
            bool isGridView,
            String searchQuery,
            VideoSortOption sortOption,
            String? errorMessage)?
        $default, {
    required TResult orElse(),
  }) {
    final _that = this;
    switch (_that) {
      case _VideoLibraryState() when $default != null:
        return $default(
            _that.videos,
            _that.folders,
            _that.favoriteVideos,
            _that.isLoading,
            _that.isGridView,
            _that.searchQuery,
            _that.sortOption,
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
            List<Video> videos,
            List<Folder> folders,
            List<Video> favoriteVideos,
            bool isLoading,
            bool isGridView,
            String searchQuery,
            VideoSortOption sortOption,
            String? errorMessage)
        $default,
  ) {
    final _that = this;
    switch (_that) {
      case _VideoLibraryState():
        return $default(
            _that.videos,
            _that.folders,
            _that.favoriteVideos,
            _that.isLoading,
            _that.isGridView,
            _that.searchQuery,
            _that.sortOption,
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
            List<Video> videos,
            List<Folder> folders,
            List<Video> favoriteVideos,
            bool isLoading,
            bool isGridView,
            String searchQuery,
            VideoSortOption sortOption,
            String? errorMessage)?
        $default,
  ) {
    final _that = this;
    switch (_that) {
      case _VideoLibraryState() when $default != null:
        return $default(
            _that.videos,
            _that.folders,
            _that.favoriteVideos,
            _that.isLoading,
            _that.isGridView,
            _that.searchQuery,
            _that.sortOption,
            _that.errorMessage);
      case _:
        return null;
    }
  }
}

/// @nodoc

class _VideoLibraryState implements VideoLibraryState {
  const _VideoLibraryState(
      {final List<Video> videos = const [],
      final List<Folder> folders = const [],
      final List<Video> favoriteVideos = const [],
      this.isLoading = false,
      this.isGridView = false,
      this.searchQuery = '',
      this.sortOption = VideoSortOption.dateAddedAsc,
      this.errorMessage})
      : _videos = videos,
        _folders = folders,
        _favoriteVideos = favoriteVideos;

  final List<Video> _videos;
  @override
  @JsonKey()
  List<Video> get videos {
    if (_videos is EqualUnmodifiableListView) return _videos;
    // ignore: implicit_dynamic_type
    return EqualUnmodifiableListView(_videos);
  }

  final List<Folder> _folders;
  @override
  @JsonKey()
  List<Folder> get folders {
    if (_folders is EqualUnmodifiableListView) return _folders;
    // ignore: implicit_dynamic_type
    return EqualUnmodifiableListView(_folders);
  }

  final List<Video> _favoriteVideos;
  @override
  @JsonKey()
  List<Video> get favoriteVideos {
    if (_favoriteVideos is EqualUnmodifiableListView) return _favoriteVideos;
    // ignore: implicit_dynamic_type
    return EqualUnmodifiableListView(_favoriteVideos);
  }

  @override
  @JsonKey()
  final bool isLoading;
  @override
  @JsonKey()
  final bool isGridView;
  @override
  @JsonKey()
  final String searchQuery;
  @override
  @JsonKey()
  final VideoSortOption sortOption;
  @override
  final String? errorMessage;

  /// Create a copy of VideoLibraryState
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  @pragma('vm:prefer-inline')
  _$VideoLibraryStateCopyWith<_VideoLibraryState> get copyWith =>
      __$VideoLibraryStateCopyWithImpl<_VideoLibraryState>(this, _$identity);

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _VideoLibraryState &&
            const DeepCollectionEquality().equals(other._videos, _videos) &&
            const DeepCollectionEquality().equals(other._folders, _folders) &&
            const DeepCollectionEquality()
                .equals(other._favoriteVideos, _favoriteVideos) &&
            (identical(other.isLoading, isLoading) ||
                other.isLoading == isLoading) &&
            (identical(other.isGridView, isGridView) ||
                other.isGridView == isGridView) &&
            (identical(other.searchQuery, searchQuery) ||
                other.searchQuery == searchQuery) &&
            (identical(other.sortOption, sortOption) ||
                other.sortOption == sortOption) &&
            (identical(other.errorMessage, errorMessage) ||
                other.errorMessage == errorMessage));
  }

  @override
  int get hashCode => Object.hash(
      runtimeType,
      const DeepCollectionEquality().hash(_videos),
      const DeepCollectionEquality().hash(_folders),
      const DeepCollectionEquality().hash(_favoriteVideos),
      isLoading,
      isGridView,
      searchQuery,
      sortOption,
      errorMessage);

  @override
  String toString() {
    return 'VideoLibraryState(videos: $videos, folders: $folders, favoriteVideos: $favoriteVideos, isLoading: $isLoading, isGridView: $isGridView, searchQuery: $searchQuery, sortOption: $sortOption, errorMessage: $errorMessage)';
  }
}

/// @nodoc
abstract mixin class _$VideoLibraryStateCopyWith<$Res>
    implements $VideoLibraryStateCopyWith<$Res> {
  factory _$VideoLibraryStateCopyWith(
          _VideoLibraryState value, $Res Function(_VideoLibraryState) _then) =
      __$VideoLibraryStateCopyWithImpl;
  @override
  @useResult
  $Res call(
      {List<Video> videos,
      List<Folder> folders,
      List<Video> favoriteVideos,
      bool isLoading,
      bool isGridView,
      String searchQuery,
      VideoSortOption sortOption,
      String? errorMessage});
}

/// @nodoc
class __$VideoLibraryStateCopyWithImpl<$Res>
    implements _$VideoLibraryStateCopyWith<$Res> {
  __$VideoLibraryStateCopyWithImpl(this._self, this._then);

  final _VideoLibraryState _self;
  final $Res Function(_VideoLibraryState) _then;

  /// Create a copy of VideoLibraryState
  /// with the given fields replaced by the non-null parameter values.
  @override
  @pragma('vm:prefer-inline')
  $Res call({
    Object? videos = null,
    Object? folders = null,
    Object? favoriteVideos = null,
    Object? isLoading = null,
    Object? isGridView = null,
    Object? searchQuery = null,
    Object? sortOption = null,
    Object? errorMessage = freezed,
  }) {
    return _then(_VideoLibraryState(
      videos: null == videos
          ? _self._videos
          : videos // ignore: cast_nullable_to_non_nullable
              as List<Video>,
      folders: null == folders
          ? _self._folders
          : folders // ignore: cast_nullable_to_non_nullable
              as List<Folder>,
      favoriteVideos: null == favoriteVideos
          ? _self._favoriteVideos
          : favoriteVideos // ignore: cast_nullable_to_non_nullable
              as List<Video>,
      isLoading: null == isLoading
          ? _self.isLoading
          : isLoading // ignore: cast_nullable_to_non_nullable
              as bool,
      isGridView: null == isGridView
          ? _self.isGridView
          : isGridView // ignore: cast_nullable_to_non_nullable
              as bool,
      searchQuery: null == searchQuery
          ? _self.searchQuery
          : searchQuery // ignore: cast_nullable_to_non_nullable
              as String,
      sortOption: null == sortOption
          ? _self.sortOption
          : sortOption // ignore: cast_nullable_to_non_nullable
              as VideoSortOption,
      errorMessage: freezed == errorMessage
          ? _self.errorMessage
          : errorMessage // ignore: cast_nullable_to_non_nullable
              as String?,
    ));
  }
}

// dart format on
