import 'package:flutter/material.dart';
import 'package:get/get.dart';

import '../../app/routes/app_routes.dart';
import '../../app/theme/app_text_styles.dart';
import '../../core/widgets/glass_bottom_nav.dart';
import 'translate_controller.dart';
import 'widgets/action_buttons.dart';
import 'widgets/language_selector.dart';
import 'widgets/translation_input_card.dart';
import 'widgets/translation_output_card.dart';

class TranslateScreen extends GetView<TranslateController> {
  const TranslateScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      extendBody: true,
      appBar: AppBar(
        title: const Text('NaijaLingo'),
        actions: [
          IconButton(
            onPressed: () => Get.toNamed(AppRoutes.premium),
            icon: const Icon(Icons.workspace_premium_rounded),
          ),
          IconButton(
            onPressed: () => Get.toNamed(AppRoutes.settings),
            icon: const Icon(Icons.settings_rounded),
          ),
        ],
      ),
      body: SafeArea(
        child: ListView(
          padding: const EdgeInsets.fromLTRB(20, 8, 20, 100),
          children: [
            Text(
              'Translate smarter',
              style: AppTextStyles.display.copyWith(fontSize: 30),
            ),
            const SizedBox(height: 8),
            Text(
              'Natural local translations across English, Pidgin, Yoruba, Igbo, and Hausa.',
              style: AppTextStyles.subtitle.copyWith(
                color: Theme.of(context).colorScheme.onSurfaceVariant,
              ),
            ),
            const SizedBox(height: 24),
            Obx(
              () => Row(
                children: [
                  LanguageSelector(
                    label: 'From',
                    value: controller.sourceLanguage.value,
                    languages: controller.languages,
                    onChanged: (value) =>
                        controller.sourceLanguage.value = value,
                  ),
                  Padding(
                    padding: const EdgeInsets.fromLTRB(10, 28, 10, 0),
                    child: IconButton.filledTonal(
                      onPressed: controller.swapLanguages,
                      icon: const Icon(Icons.swap_horiz_rounded),
                    ),
                  ),
                  LanguageSelector(
                    label: 'To',
                    value: controller.targetLanguage.value,
                    languages: controller.languages,
                    onChanged: (value) =>
                        controller.targetLanguage.value = value,
                  ),
                ],
              ),
            ),
            const SizedBox(height: 18),
            TranslationInputCard(
              onChanged: (value) => controller.text.value = value,
            ),
            const SizedBox(height: 16),
            Obx(
              () => ElevatedButton.icon(
                onPressed: controller.isLoading.value
                    ? null
                    : controller.translate,
                icon: const Icon(Icons.auto_awesome_rounded),
                label: Text(
                  controller.isLoading.value ? 'Translating...' : 'Translate',
                ),
              ),
            ),
            const SizedBox(height: 18),
            Obx(
              () => TranslationOutputCard(
                translation: controller.currentTranslation.value,
                isLoading: controller.isLoading.value,
              ),
            ),
            const SizedBox(height: 14),
            Obx(
              () => ActionButtons(
                onCopy: controller.copyOutput,
                onFavorite: controller.toggleFavorite,
                onShare: controller.shareOutput,
                onSpeak: controller.speakTranslation,
                isFavorite:
                    controller.currentTranslation.value?.isFavorite ?? false,
                isSpeaking: controller.speechService.isSpeaking.value,
              ),
            ),
          ],
        ),
      ),
      bottomNavigationBar: const GlassBottomNav(currentIndex: 0),
    );
  }
}
