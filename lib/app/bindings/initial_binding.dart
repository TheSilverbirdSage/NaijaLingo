import 'package:get/get.dart';

import '../../core/services/ai_service.dart';
import '../../core/services/speech_service.dart';
import '../../core/services/subscription_service.dart';
import '../../data/repositories/phrasebook_repository.dart';
import '../../data/repositories/translation_repository.dart';

class InitialBinding extends Bindings {
  @override
  void dependencies() {
    Get.lazyPut<AiProvider>(() => GeminiAiService(), fenix: true);
    Get.putAsync<SpeechService>(() => SpeechService().init(), permanent: true);
    Get.lazyPut(() => SubscriptionService(), fenix: true);
    Get.lazyPut(() => TranslationRepository(), fenix: true);
    Get.lazyPut(() => PhrasebookRepository(), fenix: true);
  }
}
