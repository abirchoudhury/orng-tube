import '../entities/video.dart';
import '../entities/video_sort_option.dart';
import '../repositories/video_repository.dart';

class GetVideos {
  final VideoRepository _repository;

  GetVideos(this._repository);

  Future<List<Video>> call() async {
    return await _repository.getAllVideos();
  }
}

class AddVideo {
  final VideoRepository _repository;

  AddVideo(this._repository);

  Future<int> call(Video video) async {
    return await _repository.addVideo(video);
  }
}

class DeleteVideo {
  final VideoRepository _repository;

  DeleteVideo(this._repository);

  Future<void> call(int videoId) async {
    await _repository.deleteVideo(videoId);
  }
}

class UpdateVideo {
  final VideoRepository _repository;

  UpdateVideo(this._repository);

  Future<void> call(Video video) async {
    await _repository.updateVideo(video);
  }
}

class GetFavoriteVideos {
  final VideoRepository _repository;

  GetFavoriteVideos(this._repository);

  Future<List<Video>> call() async {
    return await _repository.getFavoriteVideos();
  }
}

class ToggleFavorite {
  final VideoRepository _repository;

  ToggleFavorite(this._repository);

  Future<void> call(int videoId) async {
    final isFavorite = await _repository.isFavorite(videoId);
    if (isFavorite) {
      await _repository.removeFromFavorites(videoId);
    } else {
      await _repository.addToFavorites(videoId);
    }
  }
}

class SearchVideos {
  final VideoRepository _repository;

  SearchVideos(this._repository);

  Future<List<Video>> call(String query) async {
    return await _repository.searchVideos(query);
  }
}

class GetVideosSorted {
  final VideoRepository _repository;

  GetVideosSorted(this._repository);

  Future<List<Video>> call(VideoSortOption sortOption) async {
    return await _repository.getVideosSorted(sortOption);
  }
}
