import '../entities/video.dart';
import '../entities/video_sort_option.dart';

abstract class VideoRepository {
  Future<List<Video>> getAllVideos();
  Future<List<Video>> getVideosByFolder(int folderId);
  Future<List<Video>> getFavoriteVideos();
  Future<Video?> getVideoById(int id);
  Future<int> addVideo(Video video);
  Future<void> updateVideo(Video video);
  Future<void> deleteVideo(int id);
  Future<void> addToFavorites(int videoId);
  Future<void> removeFromFavorites(int videoId);
  Future<bool> isFavorite(int videoId);
  Future<void> updateLastWatched(int videoId);
  Future<List<Video>> searchVideos(String query);
  Future<List<Video>> getVideosSorted(VideoSortOption sortOption);
}
