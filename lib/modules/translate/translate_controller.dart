import 'package:flutter/services.dart';
import 'package:get/get.dart';
import 'package:share_plus/share_plus.dart';
import 'package:uuid/uuid.dart';

import '../../app/routes/app_routes.dart';
import '../../core/constants/app_constants.dart';
import '../../core/services/ai_service.dart';
import '../../core/services/speech_service.dart';
import '../../core/services/storage_service.dart';
import '../../core/services/subscription_service.dart';
import '../../core/utils/helpers.dart';
import '../../data/models/translation_model.dart';
import '../../data/repositories/translation_repository.dart';

class TranslateController extends GetxController {
  TranslateController({
    required this.aiProvider,
    required this.repository,
    required this.speechService,
    required this.subscriptionService,
  });

  final AiProvider aiProvider;
  final TranslationRepository repository;
  final SpeechService speechService;
  final SubscriptionService subscriptionService;
  final text = ''.obs;
  final sourceLanguage = 'English'.obs;
  final targetLanguage = 'Nigerian Pidgin'.obs;
  final isLoading = false.obs;
  final currentTranslation = Rxn<TranslationModel>();

  @override
  void onInit() {
    super.onInit();
    final storage = Get.find<StorageService>();
    sourceLanguage.value = storage.defaultSourceLanguage;
    targetLanguage.value = storage.defaultTargetLanguage;
  }

  List<String> get languages =>
      AppConstants.languages.map((language) => language.name).toList();

  Future<void> translate() async {
    if (text.value.trim().isEmpty) {
      Helpers.showSnack('Add text', 'Type something to translate first.');
      return;
    }
    isLoading.value = true;
    try {
      final translated = await aiProvider.translateText(
        text: text.value.trim(),
        sourceLanguage: sourceLanguage.value,
        targetLanguage: targetLanguage.value,
      );
      final model = TranslationModel(
        id: const Uuid().v4(),
        sourceText: text.value.trim(),
        translatedText: translated,
        sourceLanguage: sourceLanguage.value,
        targetLanguage: targetLanguage.value,
        createdAt: DateTime.now(),
      );
      currentTranslation.value = model;
      await repository.save(model);
      await Get.find<StorageService>().setLanguagePreferences(
        sourceLanguage.value,
        targetLanguage.value,
      );
    } catch (error) {
      Helpers.showSnack('Translation failed', error.toString());
    } finally {
      isLoading.value = false;
    }
  }

  void swapLanguages() {
    final oldSource = sourceLanguage.value;
    sourceLanguage.value = targetLanguage.value;
    targetLanguage.value = oldSource;
  }

  Future<void> toggleFavorite() async {
    final item = currentTranslation.value;
    if (item == null) return;
    await repository.toggleFavorite(item);
    currentTranslation.value = item.copyWith(isFavorite: !item.isFavorite);
  }

  Future<void> copyOutput() async {
    final output = currentTranslation.value?.translatedText;
    if (output == null) return;
    await Clipboard.setData(ClipboardData(text: output));
    Helpers.showSnack('Copied', 'Translation copied to clipboard.');
  }

  Future<void> shareOutput() async {
    final item = currentTranslation.value;
    if (item == null) return;
    await SharePlus.instance.share(ShareParams(text: item.translatedText));
  }

  Future<void> speakTranslation() async {
    final item = currentTranslation.value;
    if (item == null) {
      Helpers.showSnack(
        'No translation yet',
        'Translate something before using voice playback.',
      );
      return;
    }

    if (!subscriptionService.isPremium.value) {
      Get.toNamed(AppRoutes.premium);
      return;
    }

    try {
      if (speechService.isSpeaking.value) {
        await speechService.stop();
        return;
      }
      await speechService.speak(
        text: item.translatedText,
        language: item.targetLanguage,
      );
    } catch (_) {
      Helpers.showSnack(
        'Audio unavailable',
        'This device could not play that translation right now.',
      );
    }
  }
}
