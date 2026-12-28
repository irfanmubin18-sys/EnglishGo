
class QuizQuestion {
  final String question;
  final String emoji;
  final List<String> options;
  final int answer;
  final String explanation;
  final String? audioText;

  const QuizQuestion({
    required this.question,
    required this.emoji,
    required this.options,
    required this.answer,
    required this.explanation,
    this.audioText,
  });
}

class LessonData {
  static final Map<String, List<QuizQuestion>> lessons = {
    'My First Words': [
      const QuizQuestion(
        question: 'Which animal says "Meow"?',
        emoji: '🐱',
        options: ['Dog', 'Cat', 'Cow'],
        answer: 1,
        explanation: 'Cat bermaksud kucing dalam Bahasa Melayu.',
        
      ),
      const QuizQuestion(
        question: 'What is this fruit?',
        emoji: '🍎',
        options: ['Apple', 'Banana', 'Orange'],
        answer: 0,
        explanation: 'Apple bermaksud epal.',
      ),
      const QuizQuestion(
        question: 'Which animal can fly?',
        emoji: '🐦',
        options: ['Fish', 'Elephant', 'Bird'],
        answer: 2,
        explanation: 'Bird bermaksud burung.',
      ),
    ],

    'Fun with Grammar': [
      const QuizQuestion(
        question: 'I have ___ apple.',
        emoji: '🍎',
        options: ['a', 'an', 'the'],
        answer: 1,
        explanation:
            'Gunakan "an" sebelum perkataan yang bermula dengan bunyi vokal.',
      ),
      const QuizQuestion(
        question: 'She ___ happy.',
        emoji: '😊',
        options: ['am', 'is', 'are'],
        answer: 1,
        explanation: 'Gunakan "is" bersama she, he atau it.',
      ),
      const QuizQuestion(
        question: 'They ___ playing.',
        emoji: '⚽',
        options: ['is', 'am', 'are'],
        answer: 2,
        explanation: 'Gunakan "are" bersama they, we atau you.',
      ),
    ],

    'Little Readers': [
      const QuizQuestion(
        question:
            'Ali has a red bag. What colour is Ali’s bag?',
        emoji: '🎒',
        options: ['Blue', 'Red', 'Green'],
        answer: 1,
        explanation:
            'Cerita menyatakan bahawa Ali mempunyai beg berwarna merah.',
      ),
      const QuizQuestion(
        question:
            'Sara has two cats. How many cats does Sara have?',
        emoji: '🐈',
        options: ['One', 'Two', 'Three'],
        answer: 1,
        explanation: '"Two" bermaksud dua.',
      ),
      const QuizQuestion(
        question:
            'Ben drinks milk every morning. What does Ben drink?',
        emoji: '🥛',
        options: ['Water', 'Juice', 'Milk'],
        answer: 2,
        explanation: 'Milk bermaksud susu.',
      ),
    ],

    'Listen & Learn': [
  QuizQuestion(
    question: 'What word do you hear?',
    emoji: '🎧',
    options: ['Dog', 'Cat', 'Bird', 'Fish'],
    answer: 1,
    explanation: 'Cat bermaksud kucing.',
    audioText: 'Cat',
  ),

  QuizQuestion(
    question: 'Listen and choose the correct word.',
    emoji: '🎧',
    options: ['Orange', 'Banana', 'Apple', 'Mango'],
    answer: 2,
    explanation: 'Apple bermaksud epal.',
    audioText: 'Apple',
  ),

  QuizQuestion(
    question: 'Which animal do you hear?',
    emoji: '🎧',
    options: ['Elephant', 'Tiger', 'Monkey', 'Rabbit'],
    answer: 0,
    explanation: 'Elephant bermaksud gajah.',
    audioText: 'Elephant',
  ),
],

    'Animals of Sabah': [
      const QuizQuestion(
        question: 'What is "monyet" in English?',
        emoji: '🐒',
        options: ['Monkey', 'Tiger', 'Cat'],
        answer: 0,
        explanation: 'Monkey bermaksud monyet.',
      ),
      const QuizQuestion(
        question: 'What is this animal called?',
        emoji: '🐘',
        options: ['Bird', 'Elephant', 'Fish'],
        answer: 1,
        explanation: 'Elephant bermaksud gajah.',
      ),
      const QuizQuestion(
        question: 'Which animal can fly?',
        emoji: '🐦',
        options: ['Monkey', 'Elephant', 'Bird'],
        answer: 2,
        explanation: 'Bird bermaksud burung.',
      ),
    ],

    'My Village': [
      const QuizQuestion(
        question: 'What is "rumah" in English?',
        emoji: '🏠',
        options: ['River', 'House', 'School'],
        answer: 1,
        explanation: 'House bermaksud rumah.',
      ),
      const QuizQuestion(
        question: 'What is "sungai" in English?',
        emoji: '🏞️',
        options: ['River', 'Mountain', 'House'],
        answer: 0,
        explanation: 'River bermaksud sungai.',
      ),
      const QuizQuestion(
        question: 'Where do children go to study?',
        emoji: '🏫',
        options: ['River', 'Mountain', 'School'],
        answer: 2,
        explanation: 'School bermaksud sekolah.',
      ),
    ],
  };

  static List<QuizQuestion> getQuestions(String title) {
    return lessons[title] ?? [];
  }
}
