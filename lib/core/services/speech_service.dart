import 'package:flutter_tts/flutter_tts.dart';
import 'package:get/get.dart';

class SpeechService extends GetxService {
  final FlutterTts _tts = FlutterTts();
  final isSpeaking = false.obs;

  Future<SpeechService> init() async {
    await _tts.awaitSpeakCompletion(true);
    _tts.setStartHandler(() => isSpeaking.value = true);
    _tts.setCompletionHandler(() => isSpeaking.value = false);
    _tts.setCancelHandler(() => isSpeaking.value = false);
    _tts.setErrorHandler((message) => isSpeaking.value = false);
    return this;
  }

  Future<void> speak({required String text, required String language}) async {
    final trimmed = text.trim();
    if (trimmed.isEmpty) return;

    await stop();
    await _tts.setLanguage(await _bestLocaleFor(language));
    await _tts.setSpeechRate(0.46);
    await _tts.setPitch(1);
    await _tts.speak(trimmed);
  }

  Future<void> stop() async {
    await _tts.stop();
    isSpeaking.value = false;
  }

  Future<String> _bestLocaleFor(String language) async {
    final preferred = _preferredLocales(language);
    final available = await _availableLanguages();

    for (final locale in preferred) {
      if (available.contains(locale.toLowerCase())) return locale;
    }

    for (final locale in preferred) {
      final prefix = locale.split('-').first.toLowerCase();
      String? match;
      for (final availableLocale in available) {
        if (availableLocale.startsWith(prefix)) {
          match = availableLocale;
          break;
        }
      }
      if (match != null) return match;
    }

    return 'en-US';
  }

  Future<Set<String>> _availableLanguages() async {
    try {
      final languages = await _tts.getLanguages;
      if (languages is List) {
        return languages
            .map(
              (language) =>
                  language.toString().replaceAll('_', '-').toLowerCase(),
            )
            .toSet();
      }
    } catch (_) {
      // Some engines do not expose installed voices. Fall back to en-US.
    }
    return const {'en-us'};
  }

  List<String> _preferredLocales(String language) {
    return switch (language) {
      'Yoruba' => const ['yo-NG', 'yo'],
      'Igbo' => const ['ig-NG', 'ig'],
      'Hausa' => const ['ha-NG', 'ha'],
      'Nigerian Pidgin' => const ['en-NG', 'en-US'],
      'English' => const ['en-NG', 'en-US', 'en-GB'],
      _ => const ['en-US'],
    };
  }

  @override
  void onClose() {
    _tts.stop();
    super.onClose();
  }
}
