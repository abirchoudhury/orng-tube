import 'dart:developer' as developer;
import 'package:shared_preferences/shared_preferences.dart';

class SettingsService {
  static const String _keyAutoCompress = 'auto_compress';
  static const String _keyCompressionQuality = 'compression_quality';
  static const String _keyWifiOnly = 'wifi_only';
  static const String _keyChargingOnly = 'charging_only';
  static const String _keyKeepOriginal = 'keep_original';
  static const String _keyThemeMode = 'theme_mode';

  SharedPreferences? _prefs;

  Future<void> initialize() async {
    _prefs = await SharedPreferences.getInstance();
    developer.log('Settings service initialized');
  }

  // Auto compression settings
  bool get autoCompress => _prefs?.getBool(_keyAutoCompress) ?? false;
  Future<void> setAutoCompress(bool value) async {
    await _prefs?.setBool(_keyAutoCompress, value);
  }

  // Compression quality
  String get compressionQuality => _prefs?.getString(_keyCompressionQuality) ?? 'medium';
  Future<void> setCompressionQuality(String quality) async {
    await _prefs?.setString(_keyCompressionQuality, quality);
  }

  // WiFi only compression
  bool get wifiOnly => _prefs?.getBool(_keyWifiOnly) ?? true;
  Future<void> setWifiOnly(bool value) async {
    await _prefs?.setBool(_keyWifiOnly, value);
  }

  // Charging only compression
  bool get chargingOnly => _prefs?.getBool(_keyChargingOnly) ?? false;
  Future<void> setChargingOnly(bool value) async {
    await _prefs?.setBool(_keyChargingOnly, value);
  }

  // Keep original files
  bool get keepOriginal => _prefs?.getBool(_keyKeepOriginal) ?? true;
  Future<void> setKeepOriginal(bool value) async {
    await _prefs?.setBool(_keyKeepOriginal, value);
  }

  // Theme mode
  String get themeMode => _prefs?.getString(_keyThemeMode) ?? 'system';
  Future<void> setThemeMode(String mode) async {
    await _prefs?.setString(_keyThemeMode, mode);
  }

  // Reset all settings
  Future<void> resetSettings() async {
    await _prefs?.clear();
    developer.log('Settings reset to defaults');
  }
}
