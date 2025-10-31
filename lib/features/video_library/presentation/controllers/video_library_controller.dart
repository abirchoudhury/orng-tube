import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'dart:developer' as developer;
import 'package:get_it/get_it.dart';

import '../../domain/usecases/get_videos.dart' hide GetFavoriteVideos, ToggleFavorite, SearchVideos, GetVideosSorted, AddVideo, DeleteVideo, UpdateVideo;
import '../../domain/usecases/add_video.dart';
import '../../domain/usecases/delete_video.dart';
import '../../domain/usecases/update_video.dart';
import '../../domain/usecases/get_favorite_videos.dart';
import '../../domain/usecases/toggle_favorite.dart';
import '../../domain/usecases/search_videos.dart';
import '../../domain/usecases/get_videos_sorted.dart';
import '../../domain/entities/video.dart';
import '../../domain/entities/video_sort_option.dart';
import 'video_library_state.dart';

final videoLibraryControllerProvider = StateNotifierProvider<VideoLibraryController, VideoLibraryState>((ref) {
  return GetIt.instance<VideoLibraryController>();
});

class VideoLibraryController extends StateNotifier<VideoLibraryState> {
  final GetVideos _getVideos;
  final AddVideo _addVideo;
  final DeleteVideo _deleteVideo;
  final UpdateVideo _updateVideo;
  final GetFavoriteVideos _getFavoriteVideos;
  final ToggleFavorite _toggleFavorite;
  final SearchVideos _searchVideos;
  final GetVideosSorted _getVideosSorted;

  VideoLibraryController({
    required GetVideos getVideos,
    required AddVideo addVideo,
    required DeleteVideo deleteVideo,
    required UpdateVideo updateVideo,
    required GetFavoriteVideos getFavoriteVideos,
    required ToggleFavorite toggleFavorite,
    required SearchVideos searchVideos,
    required GetVideosSorted getVideosSorted,
  }) : _getVideos = getVideos,
       _addVideo = addVideo,
       _deleteVideo = deleteVideo,
       _updateVideo = updateVideo,
       _getFavoriteVideos = getFavoriteVideos,
       _toggleFavorite = toggleFavorite,
       _searchVideos = searchVideos,
       _getVideosSorted = getVideosSorted,
       super(const VideoLibraryState());

  Future<void> loadVideos() async {
    state = state.copyWith(isLoading: true, errorMessage: null);
    
    try {
      final videos = await _getVideos();
      state = state.copyWith(
        videos: videos,
        isLoading: false,
      );
    } catch (e) {
      developer.log('Error loading videos: $e');
      state = state.copyWith(
        isLoading: false,
        errorMessage: 'Failed to load videos: ${e.toString()}',
      );
    }
  }

  Future<void> addVideo(Video video) async {
    try {
      final videoId = await _addVideo(video);
      final newVideo = video.copyWith(id: videoId);
      
      state = state.copyWith(
        videos: [newVideo, ...state.videos],
      );
    } catch (e) {
      developer.log('Error adding video: $e');
      state = state.copyWith(
        errorMessage: 'Failed to add video: ${e.toString()}',
      );
    }
  }

  Future<void> deleteVideo(int videoId) async {
    try {
      await _deleteVideo(videoId);
      
      state = state.copyWith(
        videos: state.videos.where((video) => video.id != videoId).toList(),
        favoriteVideos: state.favoriteVideos.where((video) => video.id != videoId).toList(),
      );
    } catch (e) {
      developer.log('Error deleting video: $e');
      state = state.copyWith(
        errorMessage: 'Failed to delete video: ${e.toString()}',
      );
    }
  }

  Future<void> updateVideo(Video video) async {
    try {
      await _updateVideo(video);
      
      final updatedVideos = state.videos.map((v) => v.id == video.id ? video : v).toList();
      final updatedFavorites = state.favoriteVideos.map((v) => v.id == video.id ? video : v).toList();
      
      state = state.copyWith(
        videos: updatedVideos,
        favoriteVideos: updatedFavorites,
      );
    } catch (e) {
      developer.log('Error updating video: $e');
      state = state.copyWith(
        errorMessage: 'Failed to update video: ${e.toString()}',
      );
    }
  }

  void toggleGridView() {
    state = state.copyWith(isGridView: !state.isGridView);
  }

  void updateSearchQuery(String query) {
    state = state.copyWith(searchQuery: query);
  }

  void updateSortOption(VideoSortOption sortOption) {
    state = state.copyWith(sortOption: sortOption);
  }

  Future<void> loadFavoriteVideos() async {
    try {
      final favoriteVideos = await _getFavoriteVideos();
      state = state.copyWith(favoriteVideos: favoriteVideos);
    } catch (e) {
      developer.log('Error loading favorite videos: $e');
      state = state.copyWith(
        errorMessage: 'Failed to load favorite videos: ${e.toString()}',
      );
    }
  }

  Future<void> toggleFavorite(int videoId) async {
    try {
      await _toggleFavorite(videoId);
      // Reload videos to reflect the change
      await loadVideos();
      await loadFavoriteVideos();
    } catch (e) {
      developer.log('Error toggling favorite: $e');
      state = state.copyWith(
        errorMessage: 'Failed to toggle favorite: ${e.toString()}',
      );
    }
  }

  Future<void> searchVideos(String query) async {
    try {
      final videos = await _searchVideos(query);
      state = state.copyWith(videos: videos);
    } catch (e) {
      developer.log('Error searching videos: $e');
      state = state.copyWith(
        errorMessage: 'Failed to search videos: ${e.toString()}',
      );
    }
  }

  Future<void> sortVideos(VideoSortOption sortOption) async {
    try {
      final videos = await _getVideosSorted(sortOption);
      state = state.copyWith(
        videos: videos,
        sortOption: sortOption,
      );
    } catch (e) {
      developer.log('Error sorting videos: $e');
      state = state.copyWith(
        errorMessage: 'Failed to sort videos: ${e.toString()}',
      );
    }
  }

  void clearError() {
    state = state.copyWith(errorMessage: null);
  }

  List<Video> get filteredVideos {
    // Create a mutable copy of the videos list
    List<Video> videos = List<Video>.from(state.videos);
    
    // Apply search filter
    if (state.searchQuery.isNotEmpty) {
      videos = videos.where((video) => 
        video.filename.toLowerCase().contains(state.searchQuery.toLowerCase())
      ).toList();
    }
    
    // Apply sorting
    switch (state.sortOption) {
      case VideoSortOption.dateAddedAsc:
        videos.sort((a, b) => a.dateAdded.compareTo(b.dateAdded));
        break;
      case VideoSortOption.dateAddedDesc:
        videos.sort((a, b) => b.dateAdded.compareTo(a.dateAdded));
        break;
      case VideoSortOption.nameAsc:
        videos.sort((a, b) => a.filename.compareTo(b.filename));
        break;
      case VideoSortOption.nameDesc:
        videos.sort((a, b) => b.filename.compareTo(a.filename));
        break;
      case VideoSortOption.durationAsc:
        videos.sort((a, b) => a.duration.compareTo(b.duration));
        break;
      case VideoSortOption.durationDesc:
        videos.sort((a, b) => b.duration.compareTo(a.duration));
        break;
      case VideoSortOption.sizeAsc:
        videos.sort((a, b) {
          final aSize = a.isCompressed ? a.compressedSize ?? a.originalSize ?? 0 : a.originalSize ?? 0;
          final bSize = b.isCompressed ? b.compressedSize ?? b.originalSize ?? 0 : b.originalSize ?? 0;
          return aSize.compareTo(bSize);
        });
        break;
      case VideoSortOption.sizeDesc:
        videos.sort((a, b) {
          final aSize = a.isCompressed ? a.compressedSize ?? a.originalSize ?? 0 : a.originalSize ?? 0;
          final bSize = b.isCompressed ? b.compressedSize ?? b.originalSize ?? 0 : b.originalSize ?? 0;
          return bSize.compareTo(aSize);
        });
        break;
    }
    
    return videos;
  }
}

