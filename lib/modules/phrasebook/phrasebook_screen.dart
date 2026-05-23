import 'package:flutter/material.dart';
import 'package:get/get.dart';

import '../../core/widgets/glass_bottom_nav.dart';
import 'phrasebook_controller.dart';
import 'widgets/phrase_category_card.dart';
import 'widgets/phrase_tile.dart';

class PhrasebookScreen extends GetView<PhrasebookController> {
  const PhrasebookScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      extendBody: true,
      appBar: AppBar(title: const Text('Offline Phrasebook')),
      body: SafeArea(
        child: Obx(
          () => Column(
            children: [
              Padding(
                padding: const EdgeInsets.fromLTRB(20, 8, 20, 12),
                child: DropdownButtonFormField<String>(
                  initialValue: controller.selectedLanguage.value,
                  items: controller.languages
                      .map(
                        (language) => DropdownMenuItem(
                          value: language,
                          child: Text(language),
                        ),
                      )
                      .toList(),
                  onChanged: (value) {
                    if (value != null) {
                      controller.selectedLanguage.value = value;
                    }
                  },
                ),
              ),
              SizedBox(
                height: 56,
                child: ListView.separated(
                  padding: const EdgeInsets.symmetric(horizontal: 20),
                  scrollDirection: Axis.horizontal,
                  itemCount: controller.categories.length,
                  separatorBuilder: (context, index) =>
                      const SizedBox(width: 8),
                  itemBuilder: (context, index) {
                    final category = controller.categories[index];
                    return PhraseCategoryCard(
                      category: category,
                      selected: controller.selectedCategory.value == category,
                      onTap: () => controller.selectedCategory.value = category,
                    );
                  },
                ),
              ),
              Expanded(
                child: ListView.separated(
                  padding: const EdgeInsets.fromLTRB(16, 16, 16, 104),
                  itemCount: controller.phrases.length,
                  separatorBuilder: (context, index) =>
                      const SizedBox(height: 8),
                  itemBuilder: (context, index) => PhraseTile(
                    phrase: controller.phrases[index],
                    language: controller.selectedLanguage.value,
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
      bottomNavigationBar: const GlassBottomNav(currentIndex: 3),
    );
  }
}
