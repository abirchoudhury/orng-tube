import 'package:flutter/material.dart';
import 'package:auto_route/auto_route.dart';

import '../../domain/entities/video.dart';
import '../widgets/video_card.dart';

class VideoGridView extends StatelessWidget {
  final List<Video> videos;

  const VideoGridView({
    super.key,
    required this.videos,
  });

  @override
  Widget build(BuildContext context) {
    return GridView.builder(
      padding: const EdgeInsets.all(16),
      gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
        crossAxisCount: 2,
        childAspectRatio: 0.8,
        crossAxisSpacing: 16,
        mainAxisSpacing: 16,
      ),
      itemCount: videos.length,
      itemBuilder: (context, index) {
        final video = videos[index];
        return VideoCard(
          video: video,
          onTap: () => _navigateToPlayer(context, video),
        );
      },
    );
  }

  void _navigateToPlayer(BuildContext context, Video video) {
    context.router.pushNamed('/player/${video.id}');
  }
}
