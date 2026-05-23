import 'package:get/get.dart';

import '../../core/constants/app_constants.dart';
import '../../data/models/phrase_model.dart';
import '../../data/repositories/phrasebook_repository.dart';

class PhrasebookController extends GetxController {
  final PhrasebookRepository repository = Get.find<PhrasebookRepository>();
  final selectedCategory = 'Greetings'.obs;
  final selectedLanguage = 'Nigerian Pidgin'.obs;

  List<String> get categories => repository.categories;
  List<String> get languages =>
      AppConstants.languages.map((language) => language.name).toList();
  List<PhraseModel> get phrases =>
      repository.byCategory(selectedCategory.value);
}
