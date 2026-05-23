import 'package:flutter/material.dart';
import 'package:get/get.dart';

import '../../core/constants/app_constants.dart';
import '../../core/services/storage_service.dart';
import '../../data/repositories/translation_repository.dart';

class SettingsController extends GetxController {
  final StorageService storage = Get.find<StorageService>();
  final TranslationRepository repository = Get.find<TranslationRepository>();

  late final sourceLanguage = storage.defaultSourceLanguage.obs;
  late final targetLanguage = storage.defaultTargetLanguage.obs;
  late final isDarkMode = (storage.themeMode.value == ThemeMode.dark).obs;

  List<String> get languages =>
      AppConstants.languages.map((language) => language.name).toList();

  Future<void> setDarkMode(bool value) async {
    isDarkMode.value = value;
    await storage.setThemeMode(value ? ThemeMode.dark : ThemeMode.light);
  }

  Future<void> setSource(String value) async {
    sourceLanguage.value = value;
    await storage.setLanguagePreferences(
      sourceLanguage.value,
      targetLanguage.value,
    );
  }

  Future<void> setTarget(String value) async {
    targetLanguage.value = value;
    await storage.setLanguagePreferences(
      sourceLanguage.value,
      targetLanguage.value,
    );
  }

  Future<void> clearHistory() => repository.clear();
}
