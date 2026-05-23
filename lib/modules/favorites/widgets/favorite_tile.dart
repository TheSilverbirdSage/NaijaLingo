import 'package:flutter/material.dart';

import '../../../data/models/translation_model.dart';

class FavoriteTile extends StatelessWidget {
  const FavoriteTile({super.key, required this.item, required this.onRemove});

  final TranslationModel item;
  final VoidCallback onRemove;

  @override
  Widget build(BuildContext context) {
    return Card(
      child: Padding(
        padding: const EdgeInsets.all(18),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              children: [
                Expanded(
                  child: Text(
                    item.translatedText,
                    style: Theme.of(context).textTheme.titleMedium,
                  ),
                ),
                IconButton(
                  onPressed: onRemove,
                  icon: const Icon(Icons.favorite_rounded),
                ),
              ],
            ),
            const SizedBox(height: 8),
            Text(
              item.sourceText,
              style: TextStyle(
                color: Theme.of(context).colorScheme.onSurfaceVariant,
              ),
            ),
            const SizedBox(height: 10),
            Text(
              '${item.sourceLanguage} to ${item.targetLanguage}',
              style: Theme.of(context).textTheme.labelSmall,
            ),
          ],
        ),
      ),
    );
  }
}
