import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:auto_route/auto_route.dart';
import 'package:get_it/get_it.dart';

import '../controllers/video_library_controller.dart';
import '../controllers/video_library_state.dart';
import '../../data/services/video_service.dart';
import '../widgets/video_grid_view.dart';
import '../widgets/video_list_view.dart';
import '../widgets/video_search_bar.dart';
import '../widgets/video_sort_dropdown.dart';
import '../../../../core/router/app_router.dart';

@RoutePage()
class VideoLibraryScreen extends ConsumerStatefulWidget {
  const VideoLibraryScreen({super.key});

  @override
  ConsumerState<VideoLibraryScreen> createState() => _VideoLibraryScreenState();
}

class _VideoLibraryScreenState extends ConsumerState<VideoLibraryScreen> {
  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addPostFrameCallback((_) {
      ref.read(videoLibraryControllerProvider.notifier).loadVideos();
    });
  }

  @override
  Widget build(BuildContext context) {
    final state = ref.watch(videoLibraryControllerProvider);
    final controller = ref.read(videoLibraryControllerProvider.notifier);

    return Scaffold(
      appBar: AppBar(
        title: const Text('Video Library'),
        actions: [
          IconButton(
            icon: Icon(state.isGridView ? Icons.list : Icons.grid_view),
            onPressed: controller.toggleGridView,
            tooltip: state.isGridView ? 'List View' : 'Grid View',
          ),
        ],
      ),
      body: Column(
        children: [
          // Search and Sort Bar
          Padding(
            padding: const EdgeInsets.all(16.0),
            child: Column(
              children: [
                VideoSearchBar(
                  query: state.searchQuery,
                  onChanged: controller.updateSearchQuery,
                ),
                const SizedBox(height: 8),
                VideoSortDropdown(
                  currentSort: state.sortOption,
                  onChanged: controller.updateSortOption,
                ),
              ],
            ),
          ),
          
          // Video List/Grid
          Expanded(
            child: _buildVideoContent(state),
          ),
        ],
      ),
      floatingActionButton: FloatingActionButton(
        onPressed: _showAddVideoDialog,
        child: const Icon(Icons.add),
        tooltip: 'Add Video',
      ),
    );
  }

  Widget _buildVideoContent(VideoLibraryState state) {
    if (state.isLoading) {
      return const Center(child: CircularProgressIndicator());
    }

    if (state.errorMessage != null) {
      return Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Icon(
              Icons.error_outline,
              size: 64,
              color: Theme.of(context).colorScheme.error,
            ),
            const SizedBox(height: 16),
            Text(
              state.errorMessage!,
              style: Theme.of(context).textTheme.bodyLarge,
              textAlign: TextAlign.center,
            ),
            const SizedBox(height: 16),
            ElevatedButton(
              onPressed: () {
                ref.read(videoLibraryControllerProvider.notifier).clearError();
                ref.read(videoLibraryControllerProvider.notifier).loadVideos();
              },
              child: const Text('Retry'),
            ),
          ],
        ),
      );
    }

    final videos = ref.read(videoLibraryControllerProvider.notifier).filteredVideos;

    if (videos.isEmpty) {
      return Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Icon(
              Icons.video_library_outlined,
              size: 64,
              color: Theme.of(context).colorScheme.onSurfaceVariant,
            ),
            const SizedBox(height: 16),
            Text(
              'No videos found',
              style: Theme.of(context).textTheme.headlineSmall,
            ),
            const SizedBox(height: 8),
            Text(
              'Add videos to get started',
              style: Theme.of(context).textTheme.bodyMedium,
            ),
          ],
        ),
      );
    }

    return state.isGridView
        ? VideoGridView(videos: videos)
        : VideoListView(videos: videos);
  }

  void _showAddVideoDialog() {
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        title: const Text('Add Video'),
        content: const Text('Choose how you want to add a video:'),
        actions: [
          TextButton(
            onPressed: () {
              Navigator.of(context).pop();
              _pickVideoFile();
            },
            child: const Text('From Device'),
          ),
          TextButton(
            onPressed: () {
              Navigator.of(context).pop();
              _showWebUploadDialog();
            },
            child: const Text('Web Upload'),
          ),
        ],
      ),
    );
  }

  void _pickVideoFile() async {
    try {
      final videoService = GetIt.instance<VideoService>();
      final video = await videoService.pickAndAddVideo();
      
      if (video != null) {
        final controller = ref.read(videoLibraryControllerProvider.notifier);
        await controller.addVideo(video);
        
        if (mounted) {
          ScaffoldMessenger.of(context).showSnackBar(
            SnackBar(
              content: Text('Video "${video.filename}" added successfully'),
              backgroundColor: Theme.of(context).colorScheme.primary,
            ),
          );
        }
      }
    } catch (e) {
      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
            content: Text('Error adding video: ${e.toString()}'),
            backgroundColor: Theme.of(context).colorScheme.error,
          ),
        );
      }
    }
  }

  void _showWebUploadDialog() {
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        title: const Text('Web Upload'),
        content: const Text('Start the web upload server to upload videos from any device on your WiFi network.'),
        actions: [
          TextButton(
            onPressed: () => Navigator.of(context).pop(),
            child: const Text('Cancel'),
          ),
          TextButton(
            onPressed: () {
              Navigator.of(context).pop();
              context.router.navigate(const WebUploadRoute());
            },
            child: const Text('Open Upload'),
          ),
        ],
      ),
    );
  }
}
