import '../entities/video.dart';
import '../entities/video_sort_option.dart';
import '../repositories/video_repository.dart';

class GetVideosSorted {
  final VideoRepository _repository;

  GetVideosSorted(this._repository);

  Future<List<Video>> call(VideoSortOption sortOption) async {
    return await _repository.getVideosSorted(sortOption);
  }
}
