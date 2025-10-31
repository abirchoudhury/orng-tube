import 'dart:developer' as developer;
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../data/services/compression_service.dart';
import '../../../video_library/domain/entities/video.dart';
import '../../../../core/di/service_locator.dart';

final compressionControllerProvider = StateNotifierProvider<CompressionController, CompressionState>((ref) {
  return CompressionController(
    compressionService: ref.read(compressionServiceProvider),
  );
});

final compressionServiceProvider = Provider<CompressionService>((ref) => getIt<CompressionService>());

class CompressionState {
  final bool isCompressing;
  final double progress;
  final String? currentVideoName;
  final String? errorMessage;
  final List<CompressionJob> compressionQueue;

  const CompressionState({
    this.isCompressing = false,
    this.progress = 0.0,
    this.currentVideoName,
    this.errorMessage,
    this.compressionQueue = const [],
  });

  CompressionState copyWith({
    bool? isCompressing,
    double? progress,
    String? currentVideoName,
    String? errorMessage,
    List<CompressionJob>? compressionQueue,
  }) {
    return CompressionState(
      isCompressing: isCompressing ?? this.isCompressing,
      progress: progress ?? this.progress,
      currentVideoName: currentVideoName ?? this.currentVideoName,
      errorMessage: errorMessage ?? this.errorMessage,
      compressionQueue: compressionQueue ?? this.compressionQueue,
    );
  }
}

class CompressionController extends StateNotifier<CompressionState> {
  final CompressionService _compressionService;

  CompressionController({
    required CompressionService compressionService,
  }) : _compressionService = compressionService,
       super(const CompressionState());

  Future<void> compressVideo({
    required Video video,
    required CompressionQuality quality,
  }) async {
    if (state.isCompressing) {
      state = state.copyWith(errorMessage: 'Another compression is already in progress');
      return;
    }

    state = state.copyWith(
      isCompressing: true,
      progress: 0.0,
      currentVideoName: video.filename,
      errorMessage: null,
    );

    try {
      await _compressionService.compressVideo(
        video: video,
        quality: quality,
        onProgress: (progress) {
          state = state.copyWith(progress: progress);
        },
        onError: (error) {
          state = state.copyWith(
            isCompressing: false,
            errorMessage: error,
            currentVideoName: null,
          );
        },
        onComplete: () {
          state = state.copyWith(
            isCompressing: false,
            progress: 1.0,
            currentVideoName: null,
          );
          developer.log('Compression completed for ${video.filename}');
        },
      );
    } catch (e) {
      developer.log('Compression error: $e');
      state = state.copyWith(
        isCompressing: false,
        errorMessage: 'Compression failed: ${e.toString()}',
        currentVideoName: null,
      );
    }
  }

  Future<void> cancelCompression() async {
    if (state.isCompressing) {
      await _compressionService.cancelCompression();
      state = state.copyWith(
        isCompressing: false,
        progress: 0.0,
        currentVideoName: null,
      );
    }
  }

  void clearError() {
    state = state.copyWith(errorMessage: null);
  }
}
