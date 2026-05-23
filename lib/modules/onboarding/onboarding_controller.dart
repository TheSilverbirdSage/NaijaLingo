import 'package:flutter/material.dart';
import 'package:get/get.dart';

import '../../app/routes/app_routes.dart';
import '../../core/services/storage_service.dart';

class OnboardingController extends GetxController {
  final pageController = PageController();
  final currentPage = 0.obs;
  final StorageService _storage = Get.find<StorageService>();

  final pages = const [
    (
      'Understand Every Conversation',
      'Translate between English, Pidgin, Yoruba, Igbo, and Hausa.',
    ),
    ('AI That Speaks Like Home', 'Get natural translations powered by AI.'),
    (
      'Save, Learn & Speak Better',
      'Keep useful phrases, favorites, and translation history.',
    ),
  ];

  Future<void> next() async {
    if (currentPage.value < pages.length - 1) {
      await pageController.nextPage(
        duration: const Duration(milliseconds: 350),
        curve: Curves.easeOutCubic,
      );
      return;
    }
    await _storage.setOnboardingCompleted();
    Get.offAllNamed(AppRoutes.translate);
  }

  @override
  void onClose() {
    pageController.dispose();
    super.onClose();
  }
}
