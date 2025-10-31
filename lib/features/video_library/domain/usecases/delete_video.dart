import '../repositories/video_repository.dart';

class DeleteVideo {
  final VideoRepository _repository;

  DeleteVideo(this._repository);

  Future<void> call(int videoId) async {
    await _repository.deleteVideo(videoId);
  }
}
