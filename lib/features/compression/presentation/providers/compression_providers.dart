import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../../core/di/service_locator.dart';
import '../../data/services/compression_service.dart';
import '../../../settings/data/services/settings_service.dart';

final compressionServiceProvider = Provider<CompressionService>((ref) {
  return getIt<CompressionService>();
});

final settingsServiceProvider = Provider<SettingsService>((ref) {
  return getIt<SettingsService>();
});
