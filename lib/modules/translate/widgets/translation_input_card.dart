import 'package:flutter/material.dart';

class TranslationInputCard extends StatelessWidget {
  const TranslationInputCard({super.key, required this.onChanged});

  final ValueChanged<String> onChanged;

  @override
  Widget build(BuildContext context) {
    return Card(
      child: Padding(
        padding: const EdgeInsets.all(18),
        child: TextField(
          onChanged: onChanged,
          minLines: 5,
          maxLines: 8,
          textInputAction: TextInputAction.newline,
          decoration: const InputDecoration(
            hintText: 'Type English, Pidgin, Yoruba, Igbo, or Hausa...',
            filled: false,
            border: InputBorder.none,
          ),
        ),
      ),
    );
  }
}
