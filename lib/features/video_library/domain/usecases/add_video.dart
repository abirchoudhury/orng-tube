import '../entities/video.dart';
import '../repositories/video_repository.dart';

class AddVideo {
  final VideoRepository _repository;

  AddVideo(this._repository);

  Future<int> call(Video video) async {
    return await _repository.addVideo(video);
  }
}
