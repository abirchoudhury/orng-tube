import 'package:get_it/get_it.dart';

import '../../features/video_library/data/services/video_service.dart';
import '../../features/video_library/data/repositories/video_repository_impl.dart';
import '../../features/video_library/domain/repositories/video_repository.dart';
import '../../features/video_library/domain/usecases/get_videos.dart' hide GetFavoriteVideos, ToggleFavorite, SearchVideos, GetVideosSorted, AddVideo, DeleteVideo, UpdateVideo;
import '../../features/video_library/domain/usecases/add_video.dart';
import '../../features/video_library/domain/usecases/delete_video.dart';
import '../../features/video_library/domain/usecases/update_video.dart';
import '../../features/video_library/domain/usecases/get_favorite_videos.dart';
import '../../features/video_library/domain/usecases/toggle_favorite.dart';
import '../../features/video_library/domain/usecases/search_videos.dart';
import '../../features/video_library/domain/usecases/get_videos_sorted.dart';
import '../../features/video_library/presentation/controllers/video_library_controller.dart';
import '../../features/video_player/presentation/controllers/video_player_controller.dart';
import '../../features/compression/data/services/compression_service.dart';
import '../../features/compression/presentation/controllers/compression_controller.dart';
import '../../features/settings/data/services/settings_service.dart';
import '../../features/settings/presentation/controllers/settings_controller.dart';
import '../../features/video_upload/data/services/web_upload_service.dart';
import '../../features/video_upload/presentation/controllers/web_upload_controller.dart';
import '../database/database_service.dart';
import '../services/file_service.dart';
import '../router/app_router.dart';

final GetIt getIt = GetIt.instance;

Future<void> setupServiceLocator() async {
  // Core Services (Singleton)
  getIt.registerSingleton<DatabaseService>(DatabaseService());
  getIt.registerSingleton<FileService>(FileService());
  getIt.registerSingleton<CompressionService>(CompressionService(fileService: getIt()));
  getIt.registerSingleton<SettingsService>(SettingsService());
  getIt.registerSingleton<VideoService>(VideoService(fileService: getIt()));
  getIt.registerSingleton<WebUploadService>(WebUploadService(
    fileService: getIt(),
    videoService: getIt(),
  ));
  
  // Repositories (Singleton)
  getIt.registerSingleton<VideoRepository>(
    VideoRepositoryImpl(
      databaseService: getIt(),
      fileService: getIt(),
    ),
  );
  
  // Use Cases (Factory)
  getIt.registerFactory<GetVideos>(() => GetVideos(getIt()));
  getIt.registerFactory<AddVideo>(() => AddVideo(getIt()));
  getIt.registerFactory<DeleteVideo>(() => DeleteVideo(getIt()));
  getIt.registerFactory<UpdateVideo>(() => UpdateVideo(getIt()));
  getIt.registerFactory<GetFavoriteVideos>(() => GetFavoriteVideos(getIt()));
  getIt.registerFactory<ToggleFavorite>(() => ToggleFavorite(getIt()));
  getIt.registerFactory<SearchVideos>(() => SearchVideos(getIt()));
  getIt.registerFactory<GetVideosSorted>(() => GetVideosSorted(getIt()));
  
  // Controllers (Lazy Singleton)
  getIt.registerLazySingleton<VideoLibraryController>(
    () => VideoLibraryController(
      getVideos: getIt(),
      addVideo: getIt(),
      deleteVideo: getIt(),
      updateVideo: getIt(),
      getFavoriteVideos: getIt(),
      toggleFavorite: getIt(),
      searchVideos: getIt(),
      getVideosSorted: getIt(),
    ),
  );
  
  getIt.registerLazySingleton<VideoPlayerController>(
    () => VideoPlayerController(),
  );
  
  getIt.registerLazySingleton<CompressionController>(
    () => CompressionController(
      compressionService: getIt(),
    ),
  );
  
  getIt.registerLazySingleton<SettingsController>(
    () => SettingsController(
      settingsService: getIt(),
    ),
  );
  
  getIt.registerLazySingleton<WebUploadController>(
    () => WebUploadController(),
  );
  
  // Router (Lazy Singleton)
  getIt.registerLazySingleton<AppRouter>(() => AppRouter());
  
  // Initialize core services
  await getIt<DatabaseService>().initialize();
  await getIt<SettingsService>().initialize();
}
