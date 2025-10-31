// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'video.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$Video {
  int get id;
  String get filename;
  String get path;
  int get duration;
  String? get thumbnailPath;
  DateTime get dateAdded;
  DateTime? get lastWatched;
  int? get folderId;
  bool get isCompressed;
  int? get originalSize;
  int? get compressedSize;
  String? get compressionQuality;

  /// Create a copy of Video
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @pragma('vm:prefer-inline')
  $VideoCopyWith<Video> get copyWith =>
      _$VideoCopyWithImpl<Video>(this as Video, _$identity);

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is Video &&
            (identical(other.id, id) || other.id == id) &&
            (identical(other.filename, filename) ||
                other.filename == filename) &&
            (identical(other.path, path) || other.path == path) &&
            (identical(other.duration, duration) ||
                other.duration == duration) &&
            (identical(other.thumbnailPath, thumbnailPath) ||
                other.thumbnailPath == thumbnailPath) &&
            (identical(other.dateAdded, dateAdded) ||
                other.dateAdded == dateAdded) &&
            (identical(other.lastWatched, lastWatched) ||
                other.lastWatched == lastWatched) &&
            (identical(other.folderId, folderId) ||
                other.folderId == folderId) &&
            (identical(other.isCompressed, isCompressed) ||
                other.isCompressed == isCompressed) &&
            (identical(other.originalSize, originalSize) ||
                other.originalSize == originalSize) &&
            (identical(other.compressedSize, compressedSize) ||
                other.compressedSize == compressedSize) &&
            (identical(other.compressionQuality, compressionQuality) ||
                other.compressionQuality == compressionQuality));
  }

  @override
  int get hashCode => Object.hash(
      runtimeType,
      id,
      filename,
      path,
      duration,
      thumbnailPath,
      dateAdded,
      lastWatched,
      folderId,
      isCompressed,
      originalSize,
      compressedSize,
      compressionQuality);

  @override
  String toString() {
    return 'Video(id: $id, filename: $filename, path: $path, duration: $duration, thumbnailPath: $thumbnailPath, dateAdded: $dateAdded, lastWatched: $lastWatched, folderId: $folderId, isCompressed: $isCompressed, originalSize: $originalSize, compressedSize: $compressedSize, compressionQuality: $compressionQuality)';
  }
}

/// @nodoc
abstract mixin class $VideoCopyWith<$Res> {
  factory $VideoCopyWith(Video value, $Res Function(Video) _then) =
      _$VideoCopyWithImpl;
  @useResult
  $Res call(
      {int id,
      String filename,
      String path,
      int duration,
      String? thumbnailPath,
      DateTime dateAdded,
      DateTime? lastWatched,
      int? folderId,
      bool isCompressed,
      int? originalSize,
      int? compressedSize,
      String? compressionQuality});
}

/// @nodoc
class _$VideoCopyWithImpl<$Res> implements $VideoCopyWith<$Res> {
  _$VideoCopyWithImpl(this._self, this._then);

  final Video _self;
  final $Res Function(Video) _then;

  /// Create a copy of Video
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? id = null,
    Object? filename = null,
    Object? path = null,
    Object? duration = null,
    Object? thumbnailPath = freezed,
    Object? dateAdded = null,
    Object? lastWatched = freezed,
    Object? folderId = freezed,
    Object? isCompressed = null,
    Object? originalSize = freezed,
    Object? compressedSize = freezed,
    Object? compressionQuality = freezed,
  }) {
    return _then(_self.copyWith(
      id: null == id
          ? _self.id
          : id // ignore: cast_nullable_to_non_nullable
              as int,
      filename: null == filename
          ? _self.filename
          : filename // ignore: cast_nullable_to_non_nullable
              as String,
      path: null == path
          ? _self.path
          : path // ignore: cast_nullable_to_non_nullable
              as String,
      duration: null == duration
          ? _self.duration
          : duration // ignore: cast_nullable_to_non_nullable
              as int,
      thumbnailPath: freezed == thumbnailPath
          ? _self.thumbnailPath
          : thumbnailPath // ignore: cast_nullable_to_non_nullable
              as String?,
      dateAdded: null == dateAdded
          ? _self.dateAdded
          : dateAdded // ignore: cast_nullable_to_non_nullable
              as DateTime,
      lastWatched: freezed == lastWatched
          ? _self.lastWatched
          : lastWatched // ignore: cast_nullable_to_non_nullable
              as DateTime?,
      folderId: freezed == folderId
          ? _self.folderId
          : folderId // ignore: cast_nullable_to_non_nullable
              as int?,
      isCompressed: null == isCompressed
          ? _self.isCompressed
          : isCompressed // ignore: cast_nullable_to_non_nullable
              as bool,
      originalSize: freezed == originalSize
          ? _self.originalSize
          : originalSize // ignore: cast_nullable_to_non_nullable
              as int?,
      compressedSize: freezed == compressedSize
          ? _self.compressedSize
          : compressedSize // ignore: cast_nullable_to_non_nullable
              as int?,
      compressionQuality: freezed == compressionQuality
          ? _self.compressionQuality
          : compressionQuality // ignore: cast_nullable_to_non_nullable
              as String?,
    ));
  }
}

/// Adds pattern-matching-related methods to [Video].
extension VideoPatterns on Video {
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
    TResult Function(_Video value)? $default, {
    required TResult orElse(),
  }) {
    final _that = this;
    switch (_that) {
      case _Video() when $default != null:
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
    TResult Function(_Video value) $default,
  ) {
    final _that = this;
    switch (_that) {
      case _Video():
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
    TResult? Function(_Video value)? $default,
  ) {
    final _that = this;
    switch (_that) {
      case _Video() when $default != null:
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
            int id,
            String filename,
            String path,
            int duration,
            String? thumbnailPath,
            DateTime dateAdded,
            DateTime? lastWatched,
            int? folderId,
            bool isCompressed,
            int? originalSize,
            int? compressedSize,
            String? compressionQuality)?
        $default, {
    required TResult orElse(),
  }) {
    final _that = this;
    switch (_that) {
      case _Video() when $default != null:
        return $default(
            _that.id,
            _that.filename,
            _that.path,
            _that.duration,
            _that.thumbnailPath,
            _that.dateAdded,
            _that.lastWatched,
            _that.folderId,
            _that.isCompressed,
            _that.originalSize,
            _that.compressedSize,
            _that.compressionQuality);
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
            int id,
            String filename,
            String path,
            int duration,
            String? thumbnailPath,
            DateTime dateAdded,
            DateTime? lastWatched,
            int? folderId,
            bool isCompressed,
            int? originalSize,
            int? compressedSize,
            String? compressionQuality)
        $default,
  ) {
    final _that = this;
    switch (_that) {
      case _Video():
        return $default(
            _that.id,
            _that.filename,
            _that.path,
            _that.duration,
            _that.thumbnailPath,
            _that.dateAdded,
            _that.lastWatched,
            _that.folderId,
            _that.isCompressed,
            _that.originalSize,
            _that.compressedSize,
            _that.compressionQuality);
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
            int id,
            String filename,
            String path,
            int duration,
            String? thumbnailPath,
            DateTime dateAdded,
            DateTime? lastWatched,
            int? folderId,
            bool isCompressed,
            int? originalSize,
            int? compressedSize,
            String? compressionQuality)?
        $default,
  ) {
    final _that = this;
    switch (_that) {
      case _Video() when $default != null:
        return $default(
            _that.id,
            _that.filename,
            _that.path,
            _that.duration,
            _that.thumbnailPath,
            _that.dateAdded,
            _that.lastWatched,
            _that.folderId,
            _that.isCompressed,
            _that.originalSize,
            _that.compressedSize,
            _that.compressionQuality);
      case _:
        return null;
    }
  }
}

/// @nodoc

class _Video implements Video {
  const _Video(
      {required this.id,
      required this.filename,
      required this.path,
      required this.duration,
      this.thumbnailPath,
      required this.dateAdded,
      this.lastWatched,
      this.folderId,
      this.isCompressed = false,
      this.originalSize,
      this.compressedSize,
      this.compressionQuality});

  @override
  final int id;
  @override
  final String filename;
  @override
  final String path;
  @override
  final int duration;
  @override
  final String? thumbnailPath;
  @override
  final DateTime dateAdded;
  @override
  final DateTime? lastWatched;
  @override
  final int? folderId;
  @override
  @JsonKey()
  final bool isCompressed;
  @override
  final int? originalSize;
  @override
  final int? compressedSize;
  @override
  final String? compressionQuality;

  /// Create a copy of Video
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  @pragma('vm:prefer-inline')
  _$VideoCopyWith<_Video> get copyWith =>
      __$VideoCopyWithImpl<_Video>(this, _$identity);

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _Video &&
            (identical(other.id, id) || other.id == id) &&
            (identical(other.filename, filename) ||
                other.filename == filename) &&
            (identical(other.path, path) || other.path == path) &&
            (identical(other.duration, duration) ||
                other.duration == duration) &&
            (identical(other.thumbnailPath, thumbnailPath) ||
                other.thumbnailPath == thumbnailPath) &&
            (identical(other.dateAdded, dateAdded) ||
                other.dateAdded == dateAdded) &&
            (identical(other.lastWatched, lastWatched) ||
                other.lastWatched == lastWatched) &&
            (identical(other.folderId, folderId) ||
                other.folderId == folderId) &&
            (identical(other.isCompressed, isCompressed) ||
                other.isCompressed == isCompressed) &&
            (identical(other.originalSize, originalSize) ||
                other.originalSize == originalSize) &&
            (identical(other.compressedSize, compressedSize) ||
                other.compressedSize == compressedSize) &&
            (identical(other.compressionQuality, compressionQuality) ||
                other.compressionQuality == compressionQuality));
  }

  @override
  int get hashCode => Object.hash(
      runtimeType,
      id,
      filename,
      path,
      duration,
      thumbnailPath,
      dateAdded,
      lastWatched,
      folderId,
      isCompressed,
      originalSize,
      compressedSize,
      compressionQuality);

  @override
  String toString() {
    return 'Video(id: $id, filename: $filename, path: $path, duration: $duration, thumbnailPath: $thumbnailPath, dateAdded: $dateAdded, lastWatched: $lastWatched, folderId: $folderId, isCompressed: $isCompressed, originalSize: $originalSize, compressedSize: $compressedSize, compressionQuality: $compressionQuality)';
  }
}

/// @nodoc
abstract mixin class _$VideoCopyWith<$Res> implements $VideoCopyWith<$Res> {
  factory _$VideoCopyWith(_Video value, $Res Function(_Video) _then) =
      __$VideoCopyWithImpl;
  @override
  @useResult
  $Res call(
      {int id,
      String filename,
      String path,
      int duration,
      String? thumbnailPath,
      DateTime dateAdded,
      DateTime? lastWatched,
      int? folderId,
      bool isCompressed,
      int? originalSize,
      int? compressedSize,
      String? compressionQuality});
}

/// @nodoc
class __$VideoCopyWithImpl<$Res> implements _$VideoCopyWith<$Res> {
  __$VideoCopyWithImpl(this._self, this._then);

  final _Video _self;
  final $Res Function(_Video) _then;

  /// Create a copy of Video
  /// with the given fields replaced by the non-null parameter values.
  @override
  @pragma('vm:prefer-inline')
  $Res call({
    Object? id = null,
    Object? filename = null,
    Object? path = null,
    Object? duration = null,
    Object? thumbnailPath = freezed,
    Object? dateAdded = null,
    Object? lastWatched = freezed,
    Object? folderId = freezed,
    Object? isCompressed = null,
    Object? originalSize = freezed,
    Object? compressedSize = freezed,
    Object? compressionQuality = freezed,
  }) {
    return _then(_Video(
      id: null == id
          ? _self.id
          : id // ignore: cast_nullable_to_non_nullable
              as int,
      filename: null == filename
          ? _self.filename
          : filename // ignore: cast_nullable_to_non_nullable
              as String,
      path: null == path
          ? _self.path
          : path // ignore: cast_nullable_to_non_nullable
              as String,
      duration: null == duration
          ? _self.duration
          : duration // ignore: cast_nullable_to_non_nullable
              as int,
      thumbnailPath: freezed == thumbnailPath
          ? _self.thumbnailPath
          : thumbnailPath // ignore: cast_nullable_to_non_nullable
              as String?,
      dateAdded: null == dateAdded
          ? _self.dateAdded
          : dateAdded // ignore: cast_nullable_to_non_nullable
              as DateTime,
      lastWatched: freezed == lastWatched
          ? _self.lastWatched
          : lastWatched // ignore: cast_nullable_to_non_nullable
              as DateTime?,
      folderId: freezed == folderId
          ? _self.folderId
          : folderId // ignore: cast_nullable_to_non_nullable
              as int?,
      isCompressed: null == isCompressed
          ? _self.isCompressed
          : isCompressed // ignore: cast_nullable_to_non_nullable
              as bool,
      originalSize: freezed == originalSize
          ? _self.originalSize
          : originalSize // ignore: cast_nullable_to_non_nullable
              as int?,
      compressedSize: freezed == compressedSize
          ? _self.compressedSize
          : compressedSize // ignore: cast_nullable_to_non_nullable
              as int?,
      compressionQuality: freezed == compressionQuality
          ? _self.compressionQuality
          : compressionQuality // ignore: cast_nullable_to_non_nullable
              as String?,
    ));
  }
}

/// @nodoc
mixin _$Folder {
  int get id;
  String get name;
  DateTime get createdDate;

  /// Create a copy of Folder
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @pragma('vm:prefer-inline')
  $FolderCopyWith<Folder> get copyWith =>
      _$FolderCopyWithImpl<Folder>(this as Folder, _$identity);

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is Folder &&
            (identical(other.id, id) || other.id == id) &&
            (identical(other.name, name) || other.name == name) &&
            (identical(other.createdDate, createdDate) ||
                other.createdDate == createdDate));
  }

  @override
  int get hashCode => Object.hash(runtimeType, id, name, createdDate);

  @override
  String toString() {
    return 'Folder(id: $id, name: $name, createdDate: $createdDate)';
  }
}

/// @nodoc
abstract mixin class $FolderCopyWith<$Res> {
  factory $FolderCopyWith(Folder value, $Res Function(Folder) _then) =
      _$FolderCopyWithImpl;
  @useResult
  $Res call({int id, String name, DateTime createdDate});
}

/// @nodoc
class _$FolderCopyWithImpl<$Res> implements $FolderCopyWith<$Res> {
  _$FolderCopyWithImpl(this._self, this._then);

  final Folder _self;
  final $Res Function(Folder) _then;

  /// Create a copy of Folder
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? id = null,
    Object? name = null,
    Object? createdDate = null,
  }) {
    return _then(_self.copyWith(
      id: null == id
          ? _self.id
          : id // ignore: cast_nullable_to_non_nullable
              as int,
      name: null == name
          ? _self.name
          : name // ignore: cast_nullable_to_non_nullable
              as String,
      createdDate: null == createdDate
          ? _self.createdDate
          : createdDate // ignore: cast_nullable_to_non_nullable
              as DateTime,
    ));
  }
}

/// Adds pattern-matching-related methods to [Folder].
extension FolderPatterns on Folder {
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
    TResult Function(_Folder value)? $default, {
    required TResult orElse(),
  }) {
    final _that = this;
    switch (_that) {
      case _Folder() when $default != null:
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
    TResult Function(_Folder value) $default,
  ) {
    final _that = this;
    switch (_that) {
      case _Folder():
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
    TResult? Function(_Folder value)? $default,
  ) {
    final _that = this;
    switch (_that) {
      case _Folder() when $default != null:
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
    TResult Function(int id, String name, DateTime createdDate)? $default, {
    required TResult orElse(),
  }) {
    final _that = this;
    switch (_that) {
      case _Folder() when $default != null:
        return $default(_that.id, _that.name, _that.createdDate);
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
    TResult Function(int id, String name, DateTime createdDate) $default,
  ) {
    final _that = this;
    switch (_that) {
      case _Folder():
        return $default(_that.id, _that.name, _that.createdDate);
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
    TResult? Function(int id, String name, DateTime createdDate)? $default,
  ) {
    final _that = this;
    switch (_that) {
      case _Folder() when $default != null:
        return $default(_that.id, _that.name, _that.createdDate);
      case _:
        return null;
    }
  }
}

/// @nodoc

class _Folder implements Folder {
  const _Folder(
      {required this.id, required this.name, required this.createdDate});

  @override
  final int id;
  @override
  final String name;
  @override
  final DateTime createdDate;

  /// Create a copy of Folder
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  @pragma('vm:prefer-inline')
  _$FolderCopyWith<_Folder> get copyWith =>
      __$FolderCopyWithImpl<_Folder>(this, _$identity);

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _Folder &&
            (identical(other.id, id) || other.id == id) &&
            (identical(other.name, name) || other.name == name) &&
            (identical(other.createdDate, createdDate) ||
                other.createdDate == createdDate));
  }

  @override
  int get hashCode => Object.hash(runtimeType, id, name, createdDate);

  @override
  String toString() {
    return 'Folder(id: $id, name: $name, createdDate: $createdDate)';
  }
}

/// @nodoc
abstract mixin class _$FolderCopyWith<$Res> implements $FolderCopyWith<$Res> {
  factory _$FolderCopyWith(_Folder value, $Res Function(_Folder) _then) =
      __$FolderCopyWithImpl;
  @override
  @useResult
  $Res call({int id, String name, DateTime createdDate});
}

/// @nodoc
class __$FolderCopyWithImpl<$Res> implements _$FolderCopyWith<$Res> {
  __$FolderCopyWithImpl(this._self, this._then);

  final _Folder _self;
  final $Res Function(_Folder) _then;

  /// Create a copy of Folder
  /// with the given fields replaced by the non-null parameter values.
  @override
  @pragma('vm:prefer-inline')
  $Res call({
    Object? id = null,
    Object? name = null,
    Object? createdDate = null,
  }) {
    return _then(_Folder(
      id: null == id
          ? _self.id
          : id // ignore: cast_nullable_to_non_nullable
              as int,
      name: null == name
          ? _self.name
          : name // ignore: cast_nullable_to_non_nullable
              as String,
      createdDate: null == createdDate
          ? _self.createdDate
          : createdDate // ignore: cast_nullable_to_non_nullable
              as DateTime,
    ));
  }
}

/// @nodoc
mixin _$Favorite {
  int get videoId;
  DateTime get addedDate;

  /// Create a copy of Favorite
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @pragma('vm:prefer-inline')
  $FavoriteCopyWith<Favorite> get copyWith =>
      _$FavoriteCopyWithImpl<Favorite>(this as Favorite, _$identity);

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is Favorite &&
            (identical(other.videoId, videoId) || other.videoId == videoId) &&
            (identical(other.addedDate, addedDate) ||
                other.addedDate == addedDate));
  }

  @override
  int get hashCode => Object.hash(runtimeType, videoId, addedDate);

  @override
  String toString() {
    return 'Favorite(videoId: $videoId, addedDate: $addedDate)';
  }
}

/// @nodoc
abstract mixin class $FavoriteCopyWith<$Res> {
  factory $FavoriteCopyWith(Favorite value, $Res Function(Favorite) _then) =
      _$FavoriteCopyWithImpl;
  @useResult
  $Res call({int videoId, DateTime addedDate});
}

/// @nodoc
class _$FavoriteCopyWithImpl<$Res> implements $FavoriteCopyWith<$Res> {
  _$FavoriteCopyWithImpl(this._self, this._then);

  final Favorite _self;
  final $Res Function(Favorite) _then;

  /// Create a copy of Favorite
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? videoId = null,
    Object? addedDate = null,
  }) {
    return _then(_self.copyWith(
      videoId: null == videoId
          ? _self.videoId
          : videoId // ignore: cast_nullable_to_non_nullable
              as int,
      addedDate: null == addedDate
          ? _self.addedDate
          : addedDate // ignore: cast_nullable_to_non_nullable
              as DateTime,
    ));
  }
}

/// Adds pattern-matching-related methods to [Favorite].
extension FavoritePatterns on Favorite {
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
    TResult Function(_Favorite value)? $default, {
    required TResult orElse(),
  }) {
    final _that = this;
    switch (_that) {
      case _Favorite() when $default != null:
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
    TResult Function(_Favorite value) $default,
  ) {
    final _that = this;
    switch (_that) {
      case _Favorite():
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
    TResult? Function(_Favorite value)? $default,
  ) {
    final _that = this;
    switch (_that) {
      case _Favorite() when $default != null:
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
    TResult Function(int videoId, DateTime addedDate)? $default, {
    required TResult orElse(),
  }) {
    final _that = this;
    switch (_that) {
      case _Favorite() when $default != null:
        return $default(_that.videoId, _that.addedDate);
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
    TResult Function(int videoId, DateTime addedDate) $default,
  ) {
    final _that = this;
    switch (_that) {
      case _Favorite():
        return $default(_that.videoId, _that.addedDate);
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
    TResult? Function(int videoId, DateTime addedDate)? $default,
  ) {
    final _that = this;
    switch (_that) {
      case _Favorite() when $default != null:
        return $default(_that.videoId, _that.addedDate);
      case _:
        return null;
    }
  }
}

/// @nodoc

class _Favorite implements Favorite {
  const _Favorite({required this.videoId, required this.addedDate});

  @override
  final int videoId;
  @override
  final DateTime addedDate;

  /// Create a copy of Favorite
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  @pragma('vm:prefer-inline')
  _$FavoriteCopyWith<_Favorite> get copyWith =>
      __$FavoriteCopyWithImpl<_Favorite>(this, _$identity);

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _Favorite &&
            (identical(other.videoId, videoId) || other.videoId == videoId) &&
            (identical(other.addedDate, addedDate) ||
                other.addedDate == addedDate));
  }

  @override
  int get hashCode => Object.hash(runtimeType, videoId, addedDate);

  @override
  String toString() {
    return 'Favorite(videoId: $videoId, addedDate: $addedDate)';
  }
}

/// @nodoc
abstract mixin class _$FavoriteCopyWith<$Res>
    implements $FavoriteCopyWith<$Res> {
  factory _$FavoriteCopyWith(_Favorite value, $Res Function(_Favorite) _then) =
      __$FavoriteCopyWithImpl;
  @override
  @useResult
  $Res call({int videoId, DateTime addedDate});
}

/// @nodoc
class __$FavoriteCopyWithImpl<$Res> implements _$FavoriteCopyWith<$Res> {
  __$FavoriteCopyWithImpl(this._self, this._then);

  final _Favorite _self;
  final $Res Function(_Favorite) _then;

  /// Create a copy of Favorite
  /// with the given fields replaced by the non-null parameter values.
  @override
  @pragma('vm:prefer-inline')
  $Res call({
    Object? videoId = null,
    Object? addedDate = null,
  }) {
    return _then(_Favorite(
      videoId: null == videoId
          ? _self.videoId
          : videoId // ignore: cast_nullable_to_non_nullable
              as int,
      addedDate: null == addedDate
          ? _self.addedDate
          : addedDate // ignore: cast_nullable_to_non_nullable
              as DateTime,
    ));
  }
}

/// @nodoc
mixin _$CompressionJob {
  int get id;
  int get videoId;
  CompressionStatus get status;
  CompressionQuality get qualityPreset;
  double get progress;
  DateTime get createdDate;

  /// Create a copy of CompressionJob
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @pragma('vm:prefer-inline')
  $CompressionJobCopyWith<CompressionJob> get copyWith =>
      _$CompressionJobCopyWithImpl<CompressionJob>(
          this as CompressionJob, _$identity);

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is CompressionJob &&
            (identical(other.id, id) || other.id == id) &&
            (identical(other.videoId, videoId) || other.videoId == videoId) &&
            (identical(other.status, status) || other.status == status) &&
            (identical(other.qualityPreset, qualityPreset) ||
                other.qualityPreset == qualityPreset) &&
            (identical(other.progress, progress) ||
                other.progress == progress) &&
            (identical(other.createdDate, createdDate) ||
                other.createdDate == createdDate));
  }

  @override
  int get hashCode => Object.hash(
      runtimeType, id, videoId, status, qualityPreset, progress, createdDate);

  @override
  String toString() {
    return 'CompressionJob(id: $id, videoId: $videoId, status: $status, qualityPreset: $qualityPreset, progress: $progress, createdDate: $createdDate)';
  }
}

/// @nodoc
abstract mixin class $CompressionJobCopyWith<$Res> {
  factory $CompressionJobCopyWith(
          CompressionJob value, $Res Function(CompressionJob) _then) =
      _$CompressionJobCopyWithImpl;
  @useResult
  $Res call(
      {int id,
      int videoId,
      CompressionStatus status,
      CompressionQuality qualityPreset,
      double progress,
      DateTime createdDate});
}

/// @nodoc
class _$CompressionJobCopyWithImpl<$Res>
    implements $CompressionJobCopyWith<$Res> {
  _$CompressionJobCopyWithImpl(this._self, this._then);

  final CompressionJob _self;
  final $Res Function(CompressionJob) _then;

  /// Create a copy of CompressionJob
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? id = null,
    Object? videoId = null,
    Object? status = null,
    Object? qualityPreset = null,
    Object? progress = null,
    Object? createdDate = null,
  }) {
    return _then(_self.copyWith(
      id: null == id
          ? _self.id
          : id // ignore: cast_nullable_to_non_nullable
              as int,
      videoId: null == videoId
          ? _self.videoId
          : videoId // ignore: cast_nullable_to_non_nullable
              as int,
      status: null == status
          ? _self.status
          : status // ignore: cast_nullable_to_non_nullable
              as CompressionStatus,
      qualityPreset: null == qualityPreset
          ? _self.qualityPreset
          : qualityPreset // ignore: cast_nullable_to_non_nullable
              as CompressionQuality,
      progress: null == progress
          ? _self.progress
          : progress // ignore: cast_nullable_to_non_nullable
              as double,
      createdDate: null == createdDate
          ? _self.createdDate
          : createdDate // ignore: cast_nullable_to_non_nullable
              as DateTime,
    ));
  }
}

/// Adds pattern-matching-related methods to [CompressionJob].
extension CompressionJobPatterns on CompressionJob {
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
    TResult Function(_CompressionJob value)? $default, {
    required TResult orElse(),
  }) {
    final _that = this;
    switch (_that) {
      case _CompressionJob() when $default != null:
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
    TResult Function(_CompressionJob value) $default,
  ) {
    final _that = this;
    switch (_that) {
      case _CompressionJob():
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
    TResult? Function(_CompressionJob value)? $default,
  ) {
    final _that = this;
    switch (_that) {
      case _CompressionJob() when $default != null:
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
            int id,
            int videoId,
            CompressionStatus status,
            CompressionQuality qualityPreset,
            double progress,
            DateTime createdDate)?
        $default, {
    required TResult orElse(),
  }) {
    final _that = this;
    switch (_that) {
      case _CompressionJob() when $default != null:
        return $default(_that.id, _that.videoId, _that.status,
            _that.qualityPreset, _that.progress, _that.createdDate);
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
            int id,
            int videoId,
            CompressionStatus status,
            CompressionQuality qualityPreset,
            double progress,
            DateTime createdDate)
        $default,
  ) {
    final _that = this;
    switch (_that) {
      case _CompressionJob():
        return $default(_that.id, _that.videoId, _that.status,
            _that.qualityPreset, _that.progress, _that.createdDate);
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
            int id,
            int videoId,
            CompressionStatus status,
            CompressionQuality qualityPreset,
            double progress,
            DateTime createdDate)?
        $default,
  ) {
    final _that = this;
    switch (_that) {
      case _CompressionJob() when $default != null:
        return $default(_that.id, _that.videoId, _that.status,
            _that.qualityPreset, _that.progress, _that.createdDate);
      case _:
        return null;
    }
  }
}

/// @nodoc

class _CompressionJob implements CompressionJob {
  const _CompressionJob(
      {required this.id,
      required this.videoId,
      required this.status,
      required this.qualityPreset,
      this.progress = 0.0,
      required this.createdDate});

  @override
  final int id;
  @override
  final int videoId;
  @override
  final CompressionStatus status;
  @override
  final CompressionQuality qualityPreset;
  @override
  @JsonKey()
  final double progress;
  @override
  final DateTime createdDate;

  /// Create a copy of CompressionJob
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  @pragma('vm:prefer-inline')
  _$CompressionJobCopyWith<_CompressionJob> get copyWith =>
      __$CompressionJobCopyWithImpl<_CompressionJob>(this, _$identity);

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _CompressionJob &&
            (identical(other.id, id) || other.id == id) &&
            (identical(other.videoId, videoId) || other.videoId == videoId) &&
            (identical(other.status, status) || other.status == status) &&
            (identical(other.qualityPreset, qualityPreset) ||
                other.qualityPreset == qualityPreset) &&
            (identical(other.progress, progress) ||
                other.progress == progress) &&
            (identical(other.createdDate, createdDate) ||
                other.createdDate == createdDate));
  }

  @override
  int get hashCode => Object.hash(
      runtimeType, id, videoId, status, qualityPreset, progress, createdDate);

  @override
  String toString() {
    return 'CompressionJob(id: $id, videoId: $videoId, status: $status, qualityPreset: $qualityPreset, progress: $progress, createdDate: $createdDate)';
  }
}

/// @nodoc
abstract mixin class _$CompressionJobCopyWith<$Res>
    implements $CompressionJobCopyWith<$Res> {
  factory _$CompressionJobCopyWith(
          _CompressionJob value, $Res Function(_CompressionJob) _then) =
      __$CompressionJobCopyWithImpl;
  @override
  @useResult
  $Res call(
      {int id,
      int videoId,
      CompressionStatus status,
      CompressionQuality qualityPreset,
      double progress,
      DateTime createdDate});
}

/// @nodoc
class __$CompressionJobCopyWithImpl<$Res>
    implements _$CompressionJobCopyWith<$Res> {
  __$CompressionJobCopyWithImpl(this._self, this._then);

  final _CompressionJob _self;
  final $Res Function(_CompressionJob) _then;

  /// Create a copy of CompressionJob
  /// with the given fields replaced by the non-null parameter values.
  @override
  @pragma('vm:prefer-inline')
  $Res call({
    Object? id = null,
    Object? videoId = null,
    Object? status = null,
    Object? qualityPreset = null,
    Object? progress = null,
    Object? createdDate = null,
  }) {
    return _then(_CompressionJob(
      id: null == id
          ? _self.id
          : id // ignore: cast_nullable_to_non_nullable
              as int,
      videoId: null == videoId
          ? _self.videoId
          : videoId // ignore: cast_nullable_to_non_nullable
              as int,
      status: null == status
          ? _self.status
          : status // ignore: cast_nullable_to_non_nullable
              as CompressionStatus,
      qualityPreset: null == qualityPreset
          ? _self.qualityPreset
          : qualityPreset // ignore: cast_nullable_to_non_nullable
              as CompressionQuality,
      progress: null == progress
          ? _self.progress
          : progress // ignore: cast_nullable_to_non_nullable
              as double,
      createdDate: null == createdDate
          ? _self.createdDate
          : createdDate // ignore: cast_nullable_to_non_nullable
              as DateTime,
    ));
  }
}

// dart format on
