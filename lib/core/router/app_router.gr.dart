// dart format width=80
// GENERATED CODE - DO NOT MODIFY BY HAND

// **************************************************************************
// AutoRouterGenerator
// **************************************************************************

// ignore_for_file: type=lint
// coverage:ignore-file

part of 'app_router.dart';

/// generated route for
/// [CompressionScreen]
class CompressionRoute extends PageRouteInfo<void> {
  const CompressionRoute({List<PageRouteInfo>? children})
      : super(CompressionRoute.name, initialChildren: children);

  static const String name = 'CompressionRoute';

  static PageInfo page = PageInfo(
    name,
    builder: (data) {
      return const CompressionScreen();
    },
  );
}

/// generated route for
/// [MainWrapperPage]
class MainWrapperRoute extends PageRouteInfo<void> {
  const MainWrapperRoute({List<PageRouteInfo>? children})
      : super(MainWrapperRoute.name, initialChildren: children);

  static const String name = 'MainWrapperRoute';

  static PageInfo page = PageInfo(
    name,
    builder: (data) {
      return const MainWrapperPage();
    },
  );
}

/// generated route for
/// [SettingsScreen]
class SettingsRoute extends PageRouteInfo<void> {
  const SettingsRoute({List<PageRouteInfo>? children})
      : super(SettingsRoute.name, initialChildren: children);

  static const String name = 'SettingsRoute';

  static PageInfo page = PageInfo(
    name,
    builder: (data) {
      return const SettingsScreen();
    },
  );
}

/// generated route for
/// [VideoLibraryScreen]
class VideoLibraryRoute extends PageRouteInfo<void> {
  const VideoLibraryRoute({List<PageRouteInfo>? children})
      : super(VideoLibraryRoute.name, initialChildren: children);

  static const String name = 'VideoLibraryRoute';

  static PageInfo page = PageInfo(
    name,
    builder: (data) {
      return const VideoLibraryScreen();
    },
  );
}

/// generated route for
/// [VideoPlayerScreen]
class VideoPlayerRoute extends PageRouteInfo<VideoPlayerRouteArgs> {
  VideoPlayerRoute({
    Key? key,
    required int videoId,
    List<PageRouteInfo>? children,
  }) : super(
          VideoPlayerRoute.name,
          args: VideoPlayerRouteArgs(key: key, videoId: videoId),
          rawPathParams: {'videoId': videoId},
          initialChildren: children,
        );

  static const String name = 'VideoPlayerRoute';

  static PageInfo page = PageInfo(
    name,
    builder: (data) {
      final pathParams = data.inheritedPathParams;
      final args = data.argsAs<VideoPlayerRouteArgs>(
        orElse: () =>
            VideoPlayerRouteArgs(videoId: pathParams.getInt('videoId')),
      );
      return VideoPlayerScreen(key: args.key, videoId: args.videoId);
    },
  );
}

class VideoPlayerRouteArgs {
  const VideoPlayerRouteArgs({this.key, required this.videoId});

  final Key? key;

  final int videoId;

  @override
  String toString() {
    return 'VideoPlayerRouteArgs{key: $key, videoId: $videoId}';
  }

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) return true;
    if (other is! VideoPlayerRouteArgs) return false;
    return key == other.key && videoId == other.videoId;
  }

  @override
  int get hashCode => key.hashCode ^ videoId.hashCode;
}

/// generated route for
/// [WebUploadScreen]
class WebUploadRoute extends PageRouteInfo<void> {
  const WebUploadRoute({List<PageRouteInfo>? children})
      : super(WebUploadRoute.name, initialChildren: children);

  static const String name = 'WebUploadRoute';

  static PageInfo page = PageInfo(
    name,
    builder: (data) {
      return const WebUploadScreen();
    },
  );
}
