import 'package:freezed_annotation/freezed_annotation.dart';

part 'video.freezed.dart';

@freezed
abstract class Video with _$Video {
  const factory Video({
    required int id,
    required String filename,
    required String path,
    required int duration,
    String? thumbnailPath,
    required DateTime dateAdded,
    DateTime? lastWatched,
    int? folderId,
    @Default(false) bool isCompressed,
    int? originalSize,
    int? compressedSize,
    String? compressionQuality,
  }) = _Video;
}

@freezed
abstract class Folder with _$Folder {
  const factory Folder({
    required int id,
    required String name,
    required DateTime createdDate,
  }) = _Folder;
}

@freezed
abstract class Favorite with _$Favorite {
  const factory Favorite({
    required int videoId,
    required DateTime addedDate,
  }) = _Favorite;
}

@freezed
abstract class CompressionJob with _$CompressionJob {
  const factory CompressionJob({
    required int id,
    required int videoId,
    required CompressionStatus status,
    required CompressionQuality qualityPreset,
    @Default(0.0) double progress,
    required DateTime createdDate,
  }) = _CompressionJob;
}

enum CompressionStatus {
  pending,
  processing,
  completed,
  failed,
  paused,
}

enum CompressionQuality {
  high,
  medium,
  low,
}

extension CompressionQualityExtension on CompressionQuality {
  String get displayName {
    switch (this) {
      case CompressionQuality.high:
        return 'High (720p)';
      case CompressionQuality.medium:
        return 'Medium (480p)';
      case CompressionQuality.low:
        return 'Low (360p)';
    }
  }

  String get resolution {
    switch (this) {
      case CompressionQuality.high:
        return '720p';
      case CompressionQuality.medium:
        return '480p';
      case CompressionQuality.low:
        return '360p';
    }
  }
}
