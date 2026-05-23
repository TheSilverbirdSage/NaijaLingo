class PhraseModel {
  const PhraseModel({
    required this.id,
    required this.category,
    required this.english,
    required this.pidgin,
    required this.yoruba,
    required this.igbo,
    required this.hausa,
  });

  final String id;
  final String category;
  final String english;
  final String pidgin;
  final String yoruba;
  final String igbo;
  final String hausa;

  String textForLanguage(String language) {
    return switch (language) {
      'Nigerian Pidgin' => pidgin,
      'Yoruba' => yoruba,
      'Igbo' => igbo,
      'Hausa' => hausa,
      _ => english,
    };
  }
}
