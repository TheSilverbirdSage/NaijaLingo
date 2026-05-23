import 'package:get/get.dart';

import '../../core/services/storage_service.dart';
import '../models/translation_model.dart';

class TranslationRepository {
  final StorageService _storage = Get.find<StorageService>();

  List<TranslationModel> all() {
    final items =
        _storage.translations.values
            .map(
              (value) => TranslationModel.fromJson(
                Map<dynamic, dynamic>.from(value as Map),
              ),
            )
            .toList()
          ..sort((a, b) => b.createdAt.compareTo(a.createdAt));
    return items;
  }

  List<TranslationModel> favorites() =>
      all().where((item) => item.isFavorite).toList();

  Future<void> save(TranslationModel translation) async {
    await _storage.translations.put(translation.id, translation.toJson());
  }

  Future<void> toggleFavorite(TranslationModel translation) async {
    await save(translation.copyWith(isFavorite: !translation.isFavorite));
  }

  Future<void> delete(String id) => _storage.translations.delete(id);

  Future<void> clear() => _storage.translations.clear();
}
