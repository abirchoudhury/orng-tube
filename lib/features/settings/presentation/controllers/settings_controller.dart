import 'dart:developer' as developer;
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../data/services/settings_service.dart';
import '../../../../core/di/service_locator.dart';

final settingsControllerProvider = StateNotifierProvider<SettingsController, SettingsState>((ref) {
  return SettingsController(
    settingsService: ref.read(settingsServiceProvider),
  );
});

final settingsServiceProvider = Provider<SettingsService>((ref) => getIt<SettingsService>());

class SettingsState {
  final bool autoCompress;
  final String compressionQuality;
  final bool wifiOnly;
  final bool chargingOnly;
  final bool keepOriginal;
  final String themeMode;
  final bool isLoading;

  const SettingsState({
    this.autoCompress = false,
    this.compressionQuality = 'medium',
    this.wifiOnly = true,
    this.chargingOnly = false,
    this.keepOriginal = true,
    this.themeMode = 'system',
    this.isLoading = false,
  });

  SettingsState copyWith({
    bool? autoCompress,
    String? compressionQuality,
    bool? wifiOnly,
    bool? chargingOnly,
    bool? keepOriginal,
    String? themeMode,
    bool? isLoading,
  }) {
    return SettingsState(
      autoCompress: autoCompress ?? this.autoCompress,
      compressionQuality: compressionQuality ?? this.compressionQuality,
      wifiOnly: wifiOnly ?? this.wifiOnly,
      chargingOnly: chargingOnly ?? this.chargingOnly,
      keepOriginal: keepOriginal ?? this.keepOriginal,
      themeMode: themeMode ?? this.themeMode,
      isLoading: isLoading ?? this.isLoading,
    );
  }
}

class SettingsController extends StateNotifier<SettingsState> {
  final SettingsService _settingsService;

  SettingsController({
    required SettingsService settingsService,
  }) : _settingsService = settingsService,
       super(const SettingsState());

  Future<void> loadSettings() async {
    state = state.copyWith(isLoading: true);
    
    try {
      final autoCompress = _settingsService.autoCompress;
      final compressionQuality = _settingsService.compressionQuality;
      final wifiOnly = _settingsService.wifiOnly;
      final chargingOnly = _settingsService.chargingOnly;
      final keepOriginal = _settingsService.keepOriginal;
      final themeMode = _settingsService.themeMode;

      state = state.copyWith(
        autoCompress: autoCompress,
        compressionQuality: compressionQuality,
        wifiOnly: wifiOnly,
        chargingOnly: chargingOnly,
        keepOriginal: keepOriginal,
        themeMode: themeMode,
        isLoading: false,
      );
    } catch (e) {
      developer.log('Error loading settings: $e');
      state = state.copyWith(isLoading: false);
    }
  }

  Future<void> setAutoCompress(bool value) async {
    await _settingsService.setAutoCompress(value);
    state = state.copyWith(autoCompress: value);
  }

  Future<void> setCompressionQuality(String quality) async {
    await _settingsService.setCompressionQuality(quality);
    state = state.copyWith(compressionQuality: quality);
  }

  Future<void> setWifiOnly(bool value) async {
    await _settingsService.setWifiOnly(value);
    state = state.copyWith(wifiOnly: value);
  }

  Future<void> setChargingOnly(bool value) async {
    await _settingsService.setChargingOnly(value);
    state = state.copyWith(chargingOnly: value);
  }

  Future<void> setKeepOriginal(bool value) async {
    await _settingsService.setKeepOriginal(value);
    state = state.copyWith(keepOriginal: value);
  }

  Future<void> setThemeMode(String mode) async {
    await _settingsService.setThemeMode(mode);
    state = state.copyWith(themeMode: mode);
  }

  Future<void> resetSettings() async {
    await _settingsService.resetSettings();
    state = const SettingsState();
    developer.log('Settings reset to defaults');
  }
}
