import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:hive_flutter/hive_flutter.dart';

import '../constants/storage_keys.dart';

class StorageService extends GetxService {
  late final Box _settings;
  late final Box _translations;
  final themeMode = ThemeMode.system.obs;

  Future<StorageService> init() async {
    _settings = await Hive.openBox(StorageKeys.settingsBox);
    _translations = await Hive.openBox(StorageKeys.translationsBox);
    themeMode.value = _readThemeMode();
    return this;
  }

  Box get settings => _settings;
  Box get translations => _translations;

  bool get onboardingCompleted =>
      _settings.get(StorageKeys.onboardingCompleted, defaultValue: false)
          as bool;

  Future<void> setOnboardingCompleted() =>
      _settings.put(StorageKeys.onboardingCompleted, true);

  String get defaultSourceLanguage =>
      _settings.get(StorageKeys.sourceLanguage, defaultValue: 'English')
          as String;

  String get defaultTargetLanguage =>
      _settings.get(StorageKeys.targetLanguage, defaultValue: 'Nigerian Pidgin')
          as String;

  Future<void> setLanguagePreferences(String source, String target) async {
    await _settings.put(StorageKeys.sourceLanguage, source);
    await _settings.put(StorageKeys.targetLanguage, target);
  }

  Future<void> setThemeMode(ThemeMode mode) async {
    themeMode.value = mode;
    await _settings.put(StorageKeys.themeMode, mode.name);
  }

  ThemeMode _readThemeMode() {
    final value = _settings.get(
      StorageKeys.themeMode,
      defaultValue: ThemeMode.system.name,
    );
    return ThemeMode.values.firstWhere(
      (mode) => mode.name == value,
      orElse: () => ThemeMode.system,
    );
  }
}
