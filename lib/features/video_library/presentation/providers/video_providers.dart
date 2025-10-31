import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../../core/di/service_locator.dart';
import '../../data/repositories/video_repository_impl.dart';
import '../../../../core/services/file_service.dart';

final videoRepositoryProvider = Provider<VideoRepositoryImpl>((ref) {
  return getIt<VideoRepositoryImpl>();
});

final fileServiceProvider = Provider<FileService>((ref) {
  return getIt<FileService>();
});
