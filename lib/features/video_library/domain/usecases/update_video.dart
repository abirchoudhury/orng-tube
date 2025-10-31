import '../entities/video.dart';
import '../repositories/video_repository.dart';

class UpdateVideo {
  final VideoRepository _repository;

  UpdateVideo(this._repository);

  Future<void> call(Video video) async {
    await _repository.updateVideo(video);
  }
}
