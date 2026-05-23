import '../models/phrase_model.dart';

class PhrasebookRepository {
  final phrases = const <PhraseModel>[
    PhraseModel(
      id: 'g1',
      category: 'Greetings',
      english: 'Good morning',
      pidgin: 'Good morning',
      yoruba: 'E kaaro',
      igbo: 'Ututu oma',
      hausa: 'Ina kwana',
    ),
    PhraseModel(
      id: 'g2',
      category: 'Greetings',
      english: 'How are you?',
      pidgin: 'How you dey?',
      yoruba: 'Bawo ni?',
      igbo: 'Kedu?',
      hausa: 'Yaya kake?',
    ),
    PhraseModel(
      id: 't1',
      category: 'Transport',
      english: 'Where is the bus stop?',
      pidgin: 'Where bus stop dey?',
      yoruba: 'Ibo ni ibudo oko wa?',
      igbo: 'Ebee ka ebe bosi di?',
      hausa: 'Ina tashar mota take?',
    ),
    PhraseModel(
      id: 't2',
      category: 'Transport',
      english: 'How much is the fare?',
      pidgin: 'How much be transport?',
      yoruba: 'Elo ni owo oko?',
      igbo: 'Ego ole ka ugwo uzo bu?',
      hausa: 'Nawa kudin mota?',
    ),
    PhraseModel(
      id: 'f1',
      category: 'Food',
      english: 'I am hungry',
      pidgin: 'Hunger dey catch me',
      yoruba: 'Ebi n pa mi',
      igbo: 'Aguru na-agu m',
      hausa: 'Ina jin yunwa',
    ),
    PhraseModel(
      id: 'f2',
      category: 'Food',
      english: 'Please give me water',
      pidgin: 'Abeg give me water',
      yoruba: 'Jowo fun mi ni omi',
      igbo: 'Biko nye m mmiri',
      hausa: 'Don Allah ba ni ruwa',
    ),
    PhraseModel(
      id: 's1',
      category: 'School',
      english: 'I need help with my assignment',
      pidgin: 'I need help for my assignment',
      yoruba: 'Mo nilo iranlowo pelu ise amurele mi',
      igbo: 'Achọrọ m enyemaka na ihe omume ulo akwukwo m',
      hausa: 'Ina bukatar taimako da aikin gida na',
    ),
    PhraseModel(
      id: 's2',
      category: 'School',
      english: 'Where is the library?',
      pidgin: 'Where library dey?',
      yoruba: 'Ibo ni ile ikawe wa?',
      igbo: 'Ebee ka ogbako akwukwo di?',
      hausa: 'Ina dakin karatu yake?',
    ),
    PhraseModel(
      id: 'e1',
      category: 'Emergency',
      english: 'I need a doctor',
      pidgin: 'I need doctor',
      yoruba: 'Mo nilo dokita',
      igbo: 'Achọrọ m dọkịta',
      hausa: 'Ina bukatar likita',
    ),
    PhraseModel(
      id: 'e2',
      category: 'Emergency',
      english: 'Call the police',
      pidgin: 'Call police',
      yoruba: 'Pe olopa',
      igbo: 'Kpọọ ndi uwe ojii',
      hausa: 'Kira yan sanda',
    ),
    PhraseModel(
      id: 'b1',
      category: 'Business',
      english: 'What is your last price?',
      pidgin: 'Wetin be your last price?',
      yoruba: 'Elo ni owo ikeyin?',
      igbo: 'Gini bu ego ikpeazu?',
      hausa: 'Menene farashinka na karshe?',
    ),
    PhraseModel(
      id: 'b2',
      category: 'Business',
      english: 'Send me the invoice',
      pidgin: 'Send invoice give me',
      yoruba: 'Fi iwe isanwo ranse si mi',
      igbo: 'Zitere m akwukwo ugwo',
      hausa: 'Aiko min da takardar kudi',
    ),
  ];

  List<String> get categories =>
      phrases.map((phrase) => phrase.category).toSet().toList();

  List<PhraseModel> byCategory(String category) =>
      phrases.where((phrase) => phrase.category == category).toList();
}
