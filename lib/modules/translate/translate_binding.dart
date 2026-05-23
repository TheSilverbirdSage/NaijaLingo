import 'package:get/get.dart';

import '../../core/services/ai_service.dart';
import '../../core/services/speech_service.dart';
import '../../core/services/subscription_service.dart';
import '../../data/repositories/translation_repository.dart';
import 'translate_controller.dart';

class TranslateBinding extends Bindings {
  @override
  void dependencies() {
    Get.put(
      TranslateController(
        aiProvider: Get.find<AiProvider>(),
        repository: Get.find<TranslationRepository>(),
        speechService: Get.find<SpeechService>(),
        subscriptionService: Get.find<SubscriptionService>(),
      ),
    );
  }
}
