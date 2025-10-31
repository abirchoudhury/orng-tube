import 'package:flutter/material.dart';
import 'package:auto_route/auto_route.dart';

import '../../domain/entities/video.dart';
import '../widgets/video_list_item.dart';

class VideoListView extends StatelessWidget {
  final List<Video> videos;

  const VideoListView({
    super.key,
    required this.videos,
  });

  @override
  Widget build(BuildContext context) {
    return ListView.builder(
      padding: const EdgeInsets.all(16),
      itemCount: videos.length,
      itemBuilder: (context, index) {
        final video = videos[index];
        return Padding(
          padding: const EdgeInsets.only(bottom: 8),
          child: VideoListItem(
            video: video,
            onTap: () => _navigateToPlayer(context, video),
          ),
        );
      },
    );
  }

  void _navigateToPlayer(BuildContext context, Video video) {
    context.router.pushNamed('/player/${video.id}');
  }
}
