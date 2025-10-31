import 'package:freezed_annotation/freezed_annotation.dart';

import '../../domain/entities/video.dart';
import '../../domain/entities/video_sort_option.dart';

part 'video_library_state.freezed.dart';

@freezed
abstract class VideoLibraryState with _$VideoLibraryState {
  const factory VideoLibraryState({
    @Default([]) List<Video> videos,
    @Default([]) List<Folder> folders,
    @Default([]) List<Video> favoriteVideos,
    @Default(false) bool isLoading,
    @Default(false) bool isGridView,
    @Default('') String searchQuery,
    @Default(VideoSortOption.dateAddedAsc) VideoSortOption sortOption,
    String? errorMessage,
  }) = _VideoLibraryState;
}
