import 'package:flutter/material.dart';

import '../../../data/models/translation_model.dart';

class TranslationOutputCard extends StatelessWidget {
  const TranslationOutputCard({
    super.key,
    required this.translation,
    required this.isLoading,
  });

  final TranslationModel? translation;
  final bool isLoading;

  @override
  Widget build(BuildContext context) {
    final text =
        translation?.translatedText ?? 'Your translation will appear here.';
    return Card(
      child: Container(
        width: double.infinity,
        padding: const EdgeInsets.all(20),
        child: AnimatedSwitcher(
          duration: const Duration(milliseconds: 220),
          child: isLoading
              ? const Center(
                  key: ValueKey('loading'),
                  child: Padding(
                    padding: EdgeInsets.all(28),
                    child: CircularProgressIndicator(),
                  ),
                )
              : Column(
                  key: ValueKey(text),
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      'Translation',
                      style: Theme.of(context).textTheme.labelLarge,
                    ),
                    const SizedBox(height: 12),
                    Text(
                      text,
                      style: Theme.of(
                        context,
                      ).textTheme.titleLarge?.copyWith(height: 1.35),
                    ),
                    if (translation != null) ...[
                      const SizedBox(height: 14),
                      Text(
                        '${translation!.sourceLanguage} to ${translation!.targetLanguage}',
                        style: Theme.of(context).textTheme.bodySmall?.copyWith(
                          color: Theme.of(context).colorScheme.onSurfaceVariant,
                        ),
                      ),
                    ],
                  ],
                ),
        ),
      ),
    );
  }
}
