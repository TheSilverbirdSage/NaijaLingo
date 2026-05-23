import '../../data/models/language_model.dart';

abstract class AppConstants {
  static const appName = 'NaijaLingo';
  static const tagline = 'Translate smarter. Speak locally.';

  static const languages = <LanguageModel>[
    LanguageModel(code: 'en', name: 'English', nativeName: 'English'),
    LanguageModel(code: 'pcm', name: 'Nigerian Pidgin', nativeName: 'Pidgin'),
    LanguageModel(code: 'yo', name: 'Yoruba', nativeName: 'Yoruba'),
    LanguageModel(code: 'ig', name: 'Igbo', nativeName: 'Igbo'),
    LanguageModel(code: 'ha', name: 'Hausa', nativeName: 'Hausa'),
  ];
}
