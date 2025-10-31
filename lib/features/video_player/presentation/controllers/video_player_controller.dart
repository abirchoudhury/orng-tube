import 'package:flutter_riverpod/flutter_riverpod.dart';

import 'video_player_state.dart';

final videoPlayerControllerProvider = StateNotifierProvider<VideoPlayerController, VideoPlayerState>((ref) {
  return VideoPlayerController();
});

class VideoPlayerController extends StateNotifier<VideoPlayerState> {
  VideoPlayerController() : super(const VideoPlayerState());

  void play() {
    state = state.copyWith(isPlaying: true);
  }

  void pause() {
    state = state.copyWith(isPlaying: false);
  }

  void togglePlayPause() {
    state = state.copyWith(isPlaying: !state.isPlaying);
  }

  void seekTo(double position) {
    state = state.copyWith(currentPosition: position);
  }

  void setDuration(double duration) {
    state = state.copyWith(duration: duration);
  }

  void setPlaybackSpeed(double speed) {
    state = state.copyWith(playbackSpeed: speed);
  }

  void toggleMute() {
    state = state.copyWith(isMuted: !state.isMuted);
  }

  void setVolume(double volume) {
    state = state.copyWith(volume: volume);
  }

  void toggleFullscreen() {
    state = state.copyWith(isFullscreen: !state.isFullscreen);
  }

  void setLoading(bool isLoading) {
    state = state.copyWith(isLoading: isLoading);
  }

  void setError(String errorMessage) {
    state = state.copyWith(errorMessage: errorMessage);
  }

  void clearError() {
    state = state.copyWith(errorMessage: null);
  }

  void reset() {
    state = const VideoPlayerState();
  }
}
