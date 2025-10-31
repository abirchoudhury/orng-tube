import 'package:flutter/material.dart';

import '../../domain/entities/video_sort_option.dart';

class VideoSortDropdown extends StatelessWidget {
  final VideoSortOption currentSort;
  final ValueChanged<VideoSortOption> onChanged;

  const VideoSortDropdown({
    super.key,
    required this.currentSort,
    required this.onChanged,
  });

  @override
  Widget build(BuildContext context) {
    return DropdownButtonFormField<VideoSortOption>(
      value: currentSort,
      decoration: InputDecoration(
        labelText: 'Sort by',
        border: OutlineInputBorder(
          borderRadius: BorderRadius.circular(12),
        ),
        filled: true,
        fillColor: Theme.of(context).colorScheme.surfaceVariant.withOpacity(0.3),
      ),
      items: VideoSortOption.values.map((option) {
        return DropdownMenuItem(
          value: option,
          child: Text(option.displayName),
        );
      }).toList(),
      onChanged: (value) {
        if (value != null) {
          onChanged(value);
        }
      },
    );
  }
}
