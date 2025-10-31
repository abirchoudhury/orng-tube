import 'dart:io';

import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:auto_route/auto_route.dart';
import 'package:video_player/video_player.dart' as video_player;
import 'package:chewie/chewie.dart';

import '../controllers/video_player_controller.dart';
import '../../../video_library/domain/entities/video.dart';
import '../../../video_library/data/repositories/video_repository_impl.dart';
import '../../../../core/di/service_locator.dart';

@RoutePage()
class VideoPlayerScreen extends ConsumerStatefulWidget {
  final int videoId;

  const VideoPlayerScreen({
    super.key,
    @PathParam('videoId') required this.videoId,
  });

  @override
  ConsumerState<VideoPlayerScreen> createState() => _VideoPlayerScreenState();
}

class _VideoPlayerScreenState extends ConsumerState<VideoPlayerScreen> {
  video_player.VideoPlayerController? _videoPlayerController;
  ChewieController? _chewieController;
  Video? _video;

  @override
  void initState() {
    super.initState();
    _loadVideo();
  }

  @override
  void dispose() {
    _videoPlayerController?.dispose();
    _chewieController?.dispose();
    super.dispose();
  }

  Future<void> _loadVideo() async {
    try {
      final videoRepository = getIt<VideoRepositoryImpl>();
      final video = await videoRepository.getVideoById(widget.videoId);
      
      if (video != null) {
        setState(() {
          _video = video;
        });
        await _initializePlayer();
      } else {
        _showError('Video not found');
      }
    } catch (e) {
      _showError('Failed to load video: ${e.toString()}');
    }
  }

  Future<void> _initializePlayer() async {
    if (_video == null) return;

    try {
      _videoPlayerController = video_player.VideoPlayerController.file(
        File(_video!.path),
      );

      await _videoPlayerController!.initialize();

      _chewieController = ChewieController(
        videoPlayerController: _videoPlayerController!,
        autoPlay: true,
        looping: false,
        showOptions: true,
        showControls: true,
        showControlsOnInitialize: true,
        materialProgressColors: ChewieProgressColors(
          playedColor: Theme.of(context).colorScheme.primary,
          handleColor: Theme.of(context).colorScheme.primary,
          backgroundColor: Theme.of(context).colorScheme.surfaceVariant,
          bufferedColor: Theme.of(context).colorScheme.surfaceVariant,
        ),
        placeholder: Container(
          color: Theme.of(context).colorScheme.surface,
          child: const Center(
            child: CircularProgressIndicator(),
          ),
        ),
        autoInitialize: true,
      );

      setState(() {});

      // Update last watched time
      final videoRepository = getIt<VideoRepositoryImpl>();
      await videoRepository.updateLastWatched(_video!.id);
    } catch (e) {
      _showError('Failed to initialize player: ${e.toString()}');
    }
  }

  void _showError(String message) {
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text(message),
        backgroundColor: Theme.of(context).colorScheme.error,
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final playerState = ref.watch(videoPlayerControllerProvider);

    return Scaffold(
      backgroundColor: Colors.black,
      appBar: AppBar(
        backgroundColor: Colors.transparent,
        foregroundColor: Colors.white,
        elevation: 0,
        leading: IconButton(
          icon: const Icon(Icons.arrow_back),
          onPressed: () => context.router.maybePop(),
        ),
        actions: [
          IconButton(
            icon: Icon(playerState.isFullscreen ? Icons.fullscreen_exit : Icons.fullscreen),
            onPressed: () {
              ref.read(videoPlayerControllerProvider.notifier).toggleFullscreen();
            },
          ),
        ],
      ),
      body: _buildPlayerContent(),
    );
  }

  Widget _buildPlayerContent() {
    if (_video == null) {
      return const Center(
        child: CircularProgressIndicator(color: Colors.white),
      );
    }

    if (_chewieController == null) {
      return const Center(
        child: CircularProgressIndicator(color: Colors.white),
      );
    }

    return Center(
      child: AspectRatio(
        aspectRatio: _videoPlayerController!.value.aspectRatio,
        child: Chewie(controller: _chewieController!),
      ),
    );
  }
}
