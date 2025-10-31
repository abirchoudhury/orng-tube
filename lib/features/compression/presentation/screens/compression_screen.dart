import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:auto_route/auto_route.dart';

import '../controllers/compression_controller.dart';
import '../../../video_library/domain/entities/video.dart';
import '../widgets/compression_progress_card.dart';
import '../widgets/compression_settings_card.dart';

@RoutePage()
class CompressionScreen extends ConsumerStatefulWidget {
  const CompressionScreen({super.key});

  @override
  ConsumerState<CompressionScreen> createState() => _CompressionScreenState();
}

class _CompressionScreenState extends ConsumerState<CompressionScreen> {
  @override
  Widget build(BuildContext context) {
    final state = ref.watch(compressionControllerProvider);
    final controller = ref.read(compressionControllerProvider.notifier);

    return Scaffold(
      appBar: AppBar(
        title: const Text('Video Compression'),
        actions: [
          if (state.isCompressing)
            IconButton(
              icon: const Icon(Icons.stop),
              onPressed: controller.cancelCompression,
              tooltip: 'Cancel Compression',
            ),
        ],
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Compression Settings
            CompressionSettingsCard(),
            
            const SizedBox(height: 16),
            
            // Current Compression Progress
            if (state.isCompressing) ...[
              CompressionProgressCard(
                videoName: state.currentVideoName ?? 'Unknown',
                progress: state.progress,
                onCancel: controller.cancelCompression,
              ),
              const SizedBox(height: 16),
            ],
            
            // Error Message
            if (state.errorMessage != null) ...[
              Card(
                color: Theme.of(context).colorScheme.errorContainer,
                child: Padding(
                  padding: const EdgeInsets.all(16),
                  child: Row(
                    children: [
                      Icon(
                        Icons.error_outline,
                        color: Theme.of(context).colorScheme.onErrorContainer,
                      ),
                      const SizedBox(width: 12),
                      Expanded(
                        child: Text(
                          state.errorMessage!,
                          style: TextStyle(
                            color: Theme.of(context).colorScheme.onErrorContainer,
                          ),
                        ),
                      ),
                      IconButton(
                        icon: const Icon(Icons.close),
                        onPressed: controller.clearError,
                        color: Theme.of(context).colorScheme.onErrorContainer,
                      ),
                    ],
                  ),
                ),
              ),
              const SizedBox(height: 16),
            ],
            
            // Compression Queue
            _buildCompressionQueue(state),
            
            const SizedBox(height: 16),
            
            // Storage Information
            _buildStorageInfo(),
          ],
        ),
      ),
    );
  }

  Widget _buildCompressionQueue(CompressionState state) {
    return Card(
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              'Compression Queue',
              style: Theme.of(context).textTheme.titleLarge,
            ),
            const SizedBox(height: 8),
            if (state.compressionQueue.isEmpty)
              Text(
                'No videos in queue',
                style: Theme.of(context).textTheme.bodyMedium,
              )
            else
              ...state.compressionQueue.map((job) => Padding(
                padding: const EdgeInsets.only(bottom: 8),
                child: ListTile(
                  leading: Icon(
                    _getStatusIcon(job.status),
                    color: _getStatusColor(job.status),
                  ),
                  title: Text('Video ID: ${job.videoId}'),
                  subtitle: Text('${job.qualityPreset.displayName} - ${(job.progress * 100).toInt()}%'),
                  trailing: job.status == CompressionStatus.processing
                      ? SizedBox(
                          width: 20,
                          height: 20,
                          child: CircularProgressIndicator(
                            value: job.progress,
                            strokeWidth: 2,
                          ),
                        )
                      : null,
                ),
              )),
          ],
        ),
      ),
    );
  }

  Widget _buildStorageInfo() {
    return Card(
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              'Storage Information',
              style: Theme.of(context).textTheme.titleLarge,
            ),
            const SizedBox(height: 8),
            Row(
              children: [
                Expanded(
                  child: _buildStorageItem(
                    'Original Size',
                    '2.5 GB',
                    Icons.storage,
                  ),
                ),
                Expanded(
                  child: _buildStorageItem(
                    'Compressed Size',
                    '1.2 GB',
                    Icons.compress,
                  ),
                ),
                Expanded(
                  child: _buildStorageItem(
                    'Space Saved',
                    '1.3 GB',
                    Icons.savings,
                  ),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildStorageItem(String label, String value, IconData icon) {
    return Column(
      children: [
        Icon(icon, size: 32),
        const SizedBox(height: 8),
        Text(
          value,
          style: Theme.of(context).textTheme.titleMedium,
        ),
        Text(
          label,
          style: Theme.of(context).textTheme.bodySmall,
          textAlign: TextAlign.center,
        ),
      ],
    );
  }

  IconData _getStatusIcon(CompressionStatus status) {
    switch (status) {
      case CompressionStatus.pending:
        return Icons.schedule;
      case CompressionStatus.processing:
        return Icons.play_circle;
      case CompressionStatus.completed:
        return Icons.check_circle;
      case CompressionStatus.failed:
        return Icons.error;
      case CompressionStatus.paused:
        return Icons.pause_circle;
    }
  }

  Color _getStatusColor(CompressionStatus status) {
    switch (status) {
      case CompressionStatus.pending:
        return Colors.orange;
      case CompressionStatus.processing:
        return Colors.blue;
      case CompressionStatus.completed:
        return Colors.green;
      case CompressionStatus.failed:
        return Colors.red;
      case CompressionStatus.paused:
        return Colors.grey;
    }
  }
}
