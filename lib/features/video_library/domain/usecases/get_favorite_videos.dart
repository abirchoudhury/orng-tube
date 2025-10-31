import '../entities/video.dart';
import '../repositories/video_repository.dart';

class GetFavoriteVideos {
  final VideoRepository _repository;

  GetFavoriteVideos(this._repository);

  Future<List<Video>> call() async {
    return await _repository.getFavoriteVideos();
  }
}
