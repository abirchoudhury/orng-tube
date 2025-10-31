import 'package:auto_route/auto_route.dart';
import 'package:flutter/material.dart';

import '../../features/video_library/presentation/screens/video_library_screen.dart';
import '../../features/video_player/presentation/screens/video_player_screen.dart';
import '../../features/compression/presentation/screens/compression_screen.dart';
import '../../features/settings/presentation/screens/settings_screen.dart';
import '../../features/video_upload/presentation/screens/web_upload_screen.dart';

part 'app_router.gr.dart';

@AutoRouterConfig()
class AppRouter extends RootStackRouter {
  @override
  RouteType get defaultRouteType => const RouteType.adaptive();

  @override
  List<AutoRoute> get routes => [
    // Main navigation with bottom bar
    AutoRoute(
      path: '/',
      page: MainWrapperRoute.page,
      children: [
        AutoRoute(
          path: 'library',
          page: VideoLibraryRoute.page,
        ),
        AutoRoute(
          path: 'compression',
          page: CompressionRoute.page,
        ),
        AutoRoute(
          path: 'upload',
          page: WebUploadRoute.page,
        ),
        AutoRoute(
          path: 'settings',
          page: SettingsRoute.page,
        ),
      ],
    ),
    
    // Video player screen (full screen)
    AutoRoute(
      path: '/player/:videoId',
      page: VideoPlayerRoute.page,
    ),
  ];
}

@RoutePage()
class MainWrapperPage extends StatelessWidget {
  const MainWrapperPage({super.key});

  @override
  Widget build(BuildContext context) {
    return const Scaffold(
      body: AutoRouter(),
      bottomNavigationBar: MainBottomNavigationBar(),
    );
  }
}

class MainBottomNavigationBar extends StatelessWidget {
  const MainBottomNavigationBar({super.key});

  @override
  Widget build(BuildContext context) {
    return BottomNavigationBar(
      type: BottomNavigationBarType.fixed,
      currentIndex: _getCurrentIndex(context),
      onTap: (index) => _onTap(context, index),
      items: const [
        BottomNavigationBarItem(
          icon: Icon(Icons.video_library),
          label: 'Library',
        ),
        BottomNavigationBarItem(
          icon: Icon(Icons.compress),
          label: 'Compression',
        ),
        BottomNavigationBarItem(
          icon: Icon(Icons.cloud_upload),
          label: 'Upload',
        ),
        BottomNavigationBarItem(
          icon: Icon(Icons.settings),
          label: 'Settings',
        ),
      ],
    );
  }

  int _getCurrentIndex(BuildContext context) {
    final location = context.router.currentPath;
    if (location.startsWith('/library')) return 0;
    if (location.startsWith('/compression')) return 1;
    if (location.startsWith('/upload')) return 2;
    if (location.startsWith('/settings')) return 3;
    return 0;
  }

  void _onTap(BuildContext context, int index) {
    switch (index) {
      case 0:
        context.router.navigate(const VideoLibraryRoute());
        break;
      case 1:
        context.router.navigate(const CompressionRoute());
        break;
      case 2:
        context.router.navigate(const WebUploadRoute());
        break;
      case 3:
        context.router.navigate(const SettingsRoute());
        break;
    }
  }
}
