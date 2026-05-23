import 'package:get/get.dart';

import '../../data/models/translation_model.dart';
import '../../data/repositories/translation_repository.dart';

class FavoritesController extends GetxController {
  final TranslationRepository repository = Get.find<TranslationRepository>();
  final favorites = <TranslationModel>[].obs;

  @override
  void onInit() {
    super.onInit();
    load();
  }

  void load() => favorites.assignAll(repository.favorites());

  Future<void> remove(TranslationModel item) async {
    await repository.toggleFavorite(item);
    load();
  }
}
