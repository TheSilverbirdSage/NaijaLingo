import 'package:flutter/material.dart';

import '../../../data/models/phrase_model.dart';

class PhraseTile extends StatelessWidget {
  const PhraseTile({super.key, required this.phrase, required this.language});

  final PhraseModel phrase;
  final String language;

  @override
  Widget build(BuildContext context) {
    return Card(
      child: Padding(
        padding: const EdgeInsets.all(18),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(phrase.english, style: Theme.of(context).textTheme.labelLarge),
            const SizedBox(height: 10),
            Text(
              phrase.textForLanguage(language),
              style: Theme.of(
                context,
              ).textTheme.titleLarge?.copyWith(height: 1.25),
            ),
          ],
        ),
      ),
    );
  }
}
