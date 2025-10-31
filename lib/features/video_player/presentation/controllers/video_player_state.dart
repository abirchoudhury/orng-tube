import 'package:freezed_annotation/freezed_annotation.dart';

part 'video_player_state.freezed.dart';

@freezed
abstract class VideoPlayerState with _$VideoPlayerState {
  const factory VideoPlayerState({
    @Default(false) bool isPlaying,
    @Default(false) bool isLoading,
    @Default(false) bool isFullscreen,
    @Default(0.0) double currentPosition,
    @Default(0.0) double duration,
    @Default(1.0) double playbackSpeed,
    @Default(false) bool isMuted,
    @Default(1.0) double volume,
    String? errorMessage,
  }) = _VideoPlayerState;
}
