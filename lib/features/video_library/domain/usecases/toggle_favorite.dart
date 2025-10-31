import '../repositories/video_repository.dart';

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
