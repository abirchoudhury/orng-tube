import 'package:flutter/material.dart';

class StorageSettingsCard extends StatelessWidget {
  const StorageSettingsCard({super.key});

  @override
  Widget build(BuildContext context) {
    return Card(
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              'Storage',
              style: Theme.of(context).textTheme.titleLarge,
            ),
            const SizedBox(height: 16),
            
            // Storage Usage
            _buildStorageItem(
              context,
              'Total Videos',
              '25',
              Icons.video_library,
            ),
            const SizedBox(height: 8),
            _buildStorageItem(
              context,
              'Total Size',
              '2.5 GB',
              Icons.storage,
            ),
            const SizedBox(height: 8),
            _buildStorageItem(
              context,
              'Compressed Size',
              '1.2 GB',
              Icons.compress,
            ),
            const SizedBox(height: 8),
            _buildStorageItem(
              context,
              'Space Saved',
              '1.3 GB',
              Icons.savings,
            ),
            
            const SizedBox(height: 16),
            
            // Clear Cache Button
            SizedBox(
              width: double.infinity,
              child: OutlinedButton(
                onPressed: () => _showClearCacheDialog(context),
                child: const Text('Clear Cache'),
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildStorageItem(
    BuildContext context,
    String label,
    String value,
    IconData icon,
  ) {
    return Row(
      children: [
        Icon(icon, size: 20),
        const SizedBox(width: 12),
        Expanded(
          child: Text(label),
        ),
        Text(
          value,
          style: Theme.of(context).textTheme.bodyMedium?.copyWith(
            fontWeight: FontWeight.w500,
          ),
        ),
      ],
    );
  }

  void _showClearCacheDialog(BuildContext context) {
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        title: const Text('Clear Cache'),
        content: const Text(
          'This will clear all cached thumbnails and temporary files. '
          'This action cannot be undone.',
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.of(context).pop(),
            child: const Text('Cancel'),
          ),
          FilledButton(
            onPressed: () {
              Navigator.of(context).pop();
              ScaffoldMessenger.of(context).showSnackBar(
                const SnackBar(content: Text('Cache cleared')),
              );
            },
            child: const Text('Clear'),
          ),
        ],
      ),
    );
  }
}
