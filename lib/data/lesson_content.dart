
class LessonContent {
  final String title;
  final String description;
  final String explanation;
  final List<String> examples;

  const LessonContent({
    required this.title,
    required this.description,
    required this.explanation,
    required this.examples,
  });
}

class LessonContentData {
  static const Map<String, LessonContent> lessons = {
    'My First Words': LessonContent(
      title: 'My First Words',
      description: 'Let us learn some English words!',
      explanation:
          'Vocabulary means learning new words.\n'
          'Dalam Bahasa Melayu, vocabulary bermaksud kosa kata.',
      examples: [
        '🐱 Cat = Kucing',
        '🍎 Apple = Epal',
        '🐦 Bird = Burung',
      ],
    ),

    'Fun with Grammar': LessonContent(
      title: 'Fun with Grammar',
      description: 'Let us build correct English sentences!',
      explanation:
          'Grammar helps us arrange words correctly.\n'
          'Grammar ialah tatabahasa yang membantu kita membina ayat.',
      examples: [
        'I have an apple.',
        'She is happy.',
        'They are playing.',
      ],
    ),

    'Little Readers': LessonContent(
      title: 'Little Readers',
      description: 'Read short stories and understand them!',
      explanation:
          'Reading helps us understand English sentences.\n'
          'Membaca membantu kita memahami maksud ayat.',
      examples: [
        'Ali has a red bag.',
        'Sara has two cats.',
        'Ben drinks milk every morning.',
      ],
    ),

    'Listen & Learn': LessonContent(
      title: 'Listen & Learn',
      description: 'Learn to recognise English words!',
      explanation:
          'Listening helps us understand spoken English.\n'
          'Mendengar membantu kita mengenali perkataan bahasa Inggeris.',
      examples: [
        '🐱 Cat = Kucing',
        '💧 Water = Air',
        '📚 Book = Buku',
      ],
    ),

    'Animals of Sabah': LessonContent(
      title: 'Animals of Sabah',
      description: 'Discover amazing animals from Sabah!',
      explanation:
          'Sabah has many wonderful animals.\n'
          'Mari belajar nama haiwan dalam Bahasa Inggeris!',
      examples: [
        '🐒 Monkey = Monyet',
        '🐘 Elephant = Gajah',
        '🐦 Bird = Burung',
      ],
    ),

    'My Village': LessonContent(
      title: 'My Village',
      description: 'Learn English words about your village!',
      explanation:
          'We can learn English using things around us.\n'
          'Kita boleh belajar Bahasa Inggeris menggunakan '
          'benda yang kita lihat setiap hari.',
      examples: [
        '🏠 House = Rumah',
        '🏞️ River = Sungai',
        '⛰️ Mountain = Gunung',
        '🏫 School = Sekolah',
      ],
    ),
  };

  static LessonContent? getContent(String title) {
    return lessons[title];
  }
}
