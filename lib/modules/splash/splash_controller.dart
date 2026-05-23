import 'package:get/get.dart';

import '../../app/routes/app_routes.dart';
import '../../core/services/storage_service.dart';

class SplashController extends GetxController {
  final StorageService _storage = Get.find<StorageService>();

  @override
  void onReady() {
    super.onReady();
    Future<void>.delayed(const Duration(milliseconds: 1200), () {
      Get.offAllNamed(
        _storage.onboardingCompleted
            ? AppRoutes.translate
            : AppRoutes.onboarding,
      );
    });
  }
}
