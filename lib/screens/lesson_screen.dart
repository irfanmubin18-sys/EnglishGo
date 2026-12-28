import 'package:flutter/material.dart';
import '../data/lesson_data.dart';
import '../theme/app_theme.dart';
import '../services/tts_service.dart';
import '../widget/game_answer_button.dart';
import '../widget/mascot_widget.dart';
import '../widget/listening_button.dart';
import '../services/progress_service.dart';
import 'quiz_result_screen.dart';

class LessonScreen extends StatefulWidget {
  final String title;
  final void Function(String title, int score) onComplete;

  const LessonScreen({
    super.key,
    required this.title,
    required this.onComplete,
  });

  @override
  State<LessonScreen> createState() => _LessonScreenState();
}

class _LessonScreenState extends State<LessonScreen> {
  late final List<QuizQuestion> questions;

  final TtsService _tts = TtsService();

  final ProgressService _progressService = ProgressService();
  int earnedPoints = 0;
  int bestScore = 0;
  int attempts = 0;

  int currentQuestion = 0;
  int? selectedAnswer;
  int score = 0;
  int hearts = 3;

  bool answered = false;
  bool finished = false;

  // Listening quiz variables
  bool hasListened = false;
  bool audioLoading = false;
  bool movingNext = false;

  @override
  void initState() {
    super.initState();
    questions = LessonData.getQuestions(widget.title);
  }

  // Play listening question audio
  Future<void> playQuestionAudio() async {
    final audioText = questions[currentQuestion].audioText;

    if (audioText == null ||
        audioLoading ||
        movingNext ||
        finished) {
      return;
    }

    final questionIndex = currentQuestion;

    setState(() {
      audioLoading = true;
    });

    try {
      await _tts.speak(audioText);

      if (!mounted) return;

      if (currentQuestion == questionIndex) {
        setState(() {
          hasListened = true;
        });
      }
    } catch (error) {
      if (!mounted) return;

      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text(
            'Audio unavailable. Please try again.',
          ),
        ),
      );
    } finally {
      if (mounted) {
        setState(() {
          audioLoading = false;
        });
      }
    }
  }

  // Check selected answer
  void checkAnswer() {
    final isListening =
        widget.title == 'Listen & Learn' &&
    questions[currentQuestion].audioText != null;
    
    if (selectedAnswer == null ||
        answered ||
        audioLoading ||
        movingNext ||
        (isListening && !hasListened)) {
      return;
    }

    _tts.stop();

    setState(() {
      answered = true;

      if (selectedAnswer ==
          questions[currentQuestion].answer) {
        score += 10;
      } else {
        if (hearts > 0) hearts--;
      }
    });
  }

  // Move to next question
  Future<void> nextQuestion() async {
    if (!answered ||
        finished ||
        audioLoading ||
        movingNext) {
      return;
    }

    setState(() {
      movingNext = true;
    });

    try {
      await _tts.stop();

      if (!mounted) return;

      if (currentQuestion < questions.length - 1) {
        setState(() {
          currentQuestion++;
          selectedAnswer = null;
          answered = false;
          hasListened = false;
          audioLoading = false;
        });
      } else {
        final previousBest =
            _progressService.getLessonProgress(widget.title)?.bestScore ?? 0;

        // MainScreen records this attempt synchronously, exactly once.
        widget.onComplete(widget.title, score);
        if (!mounted) return;

        final record = _progressService.getLessonProgress(widget.title);
        setState(() {
          bestScore = record?.bestScore ?? score;
          attempts = record?.attempts ?? 1;
          earnedPoints = record == null ? 0 : bestScore - previousBest;
          finished = true;
        });
      }
    } finally {
      if (mounted) {
        setState(() {
          movingNext = false;
        });
      }
    }
  }

  // Restart the quiz
  void restartQuiz() {
    _tts.stop();

    setState(() {
      currentQuestion = 0;
      selectedAnswer = null;
      earnedPoints = 0;
      bestScore = 0;
      attempts = 0;
      score = 0;
      hearts = 3;
      answered = false;
      finished = false;
      hasListened = false;
      audioLoading = false;
      movingNext = false;
    });
  }

  // Stop audio when leaving the screen
  @override
  void dispose() {
    _tts.stop();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    // Handle empty lesson questions
    if (questions.isEmpty) {
      return Scaffold(
        appBar: AppBar(
          title: Text(widget.title),
        ),
        body: const Center(
          child: Text('No questions available.'),
        ),
      );
    }

    // Show result screen when quiz is completed
    if (finished) {
      return _buildResultScreen();
    }

    final question = questions[currentQuestion];

    final isCorrect =
        selectedAnswer == question.answer;

    final isListening =
        widget.title == 'Listen & Learn' &&
    question.audioText != null;

    final canSelectAnswer =
        !answered &&
        !audioLoading &&
        !movingNext &&
        (!isListening || hasListened);

    return Scaffold(
      backgroundColor: const Color(0xFFFFFBF0),

      appBar: AppBar(
        title: Text(widget.title),
        backgroundColor: const Color(0xFF168A55),
        foregroundColor: Colors.white,
      ),

      body: SafeArea(
        child: Column(
          children: [

            // ==============================
            // GAME PROGRESS HEADER
            // ==============================

            Container(
              padding: const EdgeInsets.all(18),
              color: const Color(0xFF168A55),

              child: Column(
                children: [
                  Row(
                    mainAxisAlignment:
                        MainAxisAlignment.spaceBetween,

                    children: [
                      Text(
                        'Question ${currentQuestion + 1}/${questions.length}',
                        style: const TextStyle(
                          color: Colors.white,
                          fontWeight: FontWeight.w800,
                        ),
                      ),

                      Text(
                        '⭐ $score',
                        style: const TextStyle(
                          color: Colors.white,
                          fontWeight: FontWeight.w800,
                        ),
                      ),

                      Text(
                        '❤️ $hearts',
                        style: const TextStyle(
                          color: Colors.white,
                          fontWeight: FontWeight.w800,
                        ),
                      ),
                    ],
                  ),

                  const SizedBox(height: 14),

                  ClipRRect(
                    borderRadius:
                        BorderRadius.circular(12),

                    child: LinearProgressIndicator(
                      value: (currentQuestion + 1) /
                          questions.length,

                      minHeight: 12,
                      backgroundColor: Colors.white,
                      color: AppColors.yellow,
                    ),
                  ),
                ],
              ),
            ),

            // ==============================
            // QUIZ CONTENT
            // ==============================

            Expanded(
              child: ListView(
                padding: const EdgeInsets.all(18),

                children: [

                  // Question card
                  Container(
                    padding: const EdgeInsets.all(22),

                    decoration: BoxDecoration(
                      color: const Color(0xFFDFF6EA),

                      borderRadius:
                          BorderRadius.circular(25),

                      border: Border.all(
                        color: const Color(0xFFB1E6CC),
                        width: 2,
                      ),
                    ),

                    child: Column(
                      children: [

                        // Question emoji and mascot
                        Row(
                          mainAxisAlignment:
                              MainAxisAlignment.center,

                          children: [
                            Text(
                              isListening
                                  ? '🎧'
                                  : question.emoji,

                              style: const TextStyle(
                                fontSize: 58,
                              ),
                            ),

                            const SizedBox(width: 12),

                            const MascotWidget(
                              size: 100,
                            ),
                          ],
                        ),

                        const SizedBox(height: 15),

                        // Question text
                        Text(
                          question.question,

                          textAlign: TextAlign.center,

                          style: const TextStyle(
                            fontSize: 23,
                            fontWeight: FontWeight.w900,
                            color: AppColors.text,
                          ),
                        ),

                        // ==============================
                        // LISTENING BUTTON
                        // ==============================

                        if (isListening) ...[
                          const SizedBox(height: 25),

                          ListeningButton(
                            hasListened: hasListened,
                            onTap: () {
                              playQuestionAudio();
                            },
                          ),

                          const SizedBox(height: 15),

                          if (audioLoading)
                            const Padding(
                              padding: EdgeInsets.all(8),
                              child: CircularProgressIndicator(),
                            ),

                          if (!hasListened &&
                              !audioLoading)
                            const Text(
                              'Listen to the audio before answering.',
                              textAlign: TextAlign.center,

                              style: TextStyle(
                                fontSize: 13,
                                color: AppColors.darkGreen,
                                fontWeight: FontWeight.w600,
                              ),
                            ),
                        ],
                      ],
                    ),
                  ),

                  const SizedBox(height: 22),

                  // Answer section heading
                  const Text(
                    'Choose your answer!',

                    style: TextStyle(
                      fontSize: 19,
                      fontWeight: FontWeight.w900,
                      color: AppColors.text,
                    ),
                  ),

                  const SizedBox(height: 14),

                  // ==============================
                  // ANSWER OPTIONS
                  // ==============================

                  ...List.generate(
                    question.options.length,
                    (index) {
                      return Opacity(
                        opacity: isListening &&
                                !hasListened
                            ? 0.5
                            : 1.0,

                        child: GameAnswerButton(
                          text: question.options[index],

                          letter: String.fromCharCode(
                            65 + index,
                          ),

                          selected:
                              selectedAnswer == index,

                          answered: answered,

                          correct:
                              question.answer == index,

                          onTap: canSelectAnswer
                              ? () {
                                  setState(() {
                                    selectedAnswer = index;
                                  });
                                }
                              : null,
                        ),
                      );
                    },
                  ),

                  // ==============================
                  // ANSWER FEEDBACK
                  // ==============================

                  if (answered) ...[
                    const SizedBox(height: 12),

                    AnimatedContainer(
                      duration: const Duration(
                        milliseconds: 250,
                      ),

                      padding: const EdgeInsets.all(18),

                      decoration: BoxDecoration(
                        color: isCorrect
                            ? const Color(0xFFD8F7DF)
                            : const Color(0xFFFFE9B5),

                        borderRadius:
                            BorderRadius.circular(20),
                      ),

                      child: Column(
                        crossAxisAlignment:
                            CrossAxisAlignment.start,

                        children: [
                          Text(
                            isCorrect
                                ? '🎉 Bagus bah! Correct!'
                                : '💪 Tidak apa, cuba lagi!',

                            style: const TextStyle(
                              fontSize: 18,
                              fontWeight: FontWeight.w900,
                            ),
                          ),

                          const SizedBox(height: 8),

                          Text(
                            question.explanation,

                            style: const TextStyle(
                              fontSize: 15,
                              height: 1.5,
                            ),
                          ),
                        ],
                      ),
                    ),
                  ],
                ],
              ),
            ),

            // ==============================
            // BOTTOM ACTION BUTTON
            // ==============================

            Padding(
              padding: const EdgeInsets.all(18),

              child: SizedBox(
                width: double.infinity,

                child: FilledButton(
                  onPressed: selectedAnswer == null ||
                          audioLoading ||
                          movingNext ||
                          (isListening && !hasListened)
                      ? null
                      : answered
                          ? nextQuestion
                          : checkAnswer,

                  child: Padding(
                    padding: const EdgeInsets.all(14),

                    child: Text(
                      answered
                          ? currentQuestion ==
                                  questions.length - 1
                              ? 'FINISH QUIZ'
                              : 'NEXT QUESTION'
                          : 'CHECK ANSWER',

                      style: const TextStyle(
                        fontSize: 17,
                        fontWeight: FontWeight.w900,
                      ),
                    ),
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  // ==============================
  // QUIZ RESULT SCREEN
  // ==============================

  Widget _buildResultScreen() {
    return QuizResultScreen(
      lessonTitle: widget.title,
      score: score,
      maxScore: questions.length * 10,
      hearts: hearts,
      bestScore: bestScore,
      earnedPoints: earnedPoints,
      attempts: attempts,
      onRestart: restartQuiz,
    );
  }
}
