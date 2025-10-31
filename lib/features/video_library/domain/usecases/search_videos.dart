import '../entities/video.dart';
import '../repositories/video_repository.dart';

class SearchVideos {
  final VideoRepository _repository;

  SearchVideos(this._repository);

  Future<List<Video>> call(String query) async {
    return await _repository.searchVideos(query);
  }
}
