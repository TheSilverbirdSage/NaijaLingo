import 'package:get/get.dart';

import '../../data/models/translation_model.dart';
import '../../data/repositories/translation_repository.dart';

class HistoryController extends GetxController {
  final TranslationRepository repository = Get.find<TranslationRepository>();
  final query = ''.obs;
  final translations = <TranslationModel>[].obs;

  @override
  void onInit() {
    super.onInit();
    load();
  }

  void load() => translations.assignAll(repository.all());

  List<TranslationModel> get filtered {
    final term = query.value.toLowerCase();
    if (term.isEmpty) return translations;
    return translations.where((item) {
      return item.sourceText.toLowerCase().contains(term) ||
          item.translatedText.toLowerCase().contains(term) ||
          item.sourceLanguage.toLowerCase().contains(term) ||
          item.targetLanguage.toLowerCase().contains(term);
    }).toList();
  }

  Future<void> delete(String id) async {
    await repository.delete(id);
    load();
  }

  Future<void> clearAll() async {
    await repository.clear();
    load();
  }

  Future<void> toggleFavorite(TranslationModel item) async {
    await repository.toggleFavorite(item);
    load();
  }
}
