import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:get_it/get_it.dart';

import '../../data/services/web_upload_service.dart';
import '../controllers/web_upload_controller.dart';

final webUploadServiceProvider = Provider<WebUploadService>((ref) {
  return WebUploadService(
    fileService: GetIt.instance(),
    videoService: GetIt.instance(),
  );
});

final webUploadControllerProvider = StateNotifierProvider<WebUploadController, WebUploadState>((ref) {
  return WebUploadController();
});
