
import 'package:flutter/material.dart';
import '../data/lesson_content.dart';
import '../services/tts_service.dart';
import '../theme/app_theme.dart';
import '../widget/mascot_widget.dart';
import '../widget/pronunciation_card.dart';
import 'lesson_screen.dart';

class LessonIntroScreen extends StatefulWidget {
  final String title;
  final void Function(String title, int score) onLessonComplete;

  const LessonIntroScreen({
    super.key,
    required this.title,
    required this.onLessonComplete,
  });

  @override
  State<LessonIntroScreen> createState() =>
      _LessonIntroScreenState();
}

class _LessonIntroScreenState
    extends State<LessonIntroScreen> {

  final TtsService _tts = TtsService();

  // Separate English text from Malay translation
  List<String> _splitExample(String example) {
    final separators = [' = ', ' - ', ' – ', ' → ', ' : '];

    for (final separator in separators) {
      final index = example.indexOf(separator);

      if (index != -1) {
        return [
          example.substring(0, index).trim(),
          example.substring(
            index + separator.length,
          ).trim(),
        ];
      }
    }

    return [example.trim(), ''];
  }

  // Remove decorative symbols before speaking
  String _cleanText(String text) {
    return text
        .replaceAll(
          RegExp(r"[^a-zA-Z0-9\s.,!?'\-]"),
          '',
        )
        .trim();
  }

  // Play English pronunciation
  Future<void> _speak(String text) async {
    try {
      await _tts.speak(_cleanText(text));
    } catch (error) {
      if (!mounted) return;

      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text(
            'Audio is unavailable. Please try again.',
          ),
        ),
      );
    }
  }

  // Stop audio when leaving this screen
  @override
  void dispose() {
    _tts.stop();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
  final content =
      LessonContentData.getContent(widget.title);

  if (content == null) {
    return Scaffold(
      appBar: AppBar(
        title: Text(widget.title),
      ),
      body: const Center(
        child: Text('Lesson content not available.'),
      ),
    );
  }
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
            Expanded(
              child: ListView(
                padding: const EdgeInsets.all(18),
                children: [
                  // Lesson introduction banner
                  Container(
                    padding: const EdgeInsets.all(20),
                    decoration: BoxDecoration(
                      color: const Color(0xFF168A55),
                      borderRadius:
                          BorderRadius.circular(26),
                    ),
                    child: Row(
                      children: [
                        Expanded(
                          child: Column(
                            crossAxisAlignment:
                                CrossAxisAlignment.start,
                            children: [
                              Text(
                                widget.title,
                                style: const TextStyle(
                                  fontSize: 25,
                                  fontWeight:
                                      FontWeight.w900,
                                  color: Colors.white,
                                ),
                              ),

                              const SizedBox(height: 10),

                              const Text(
                                'Listen, repeat and learn!',
                                style: TextStyle(
                                  fontSize: 15,
                                  color: Colors.white,
                                ),
                              ),
                            ],
                          ),
                        ),

                        const MascotWidget(size: 105),
                      ],
                    ),
                  ),

                  const SizedBox(height: 20),

                  // Lesson explanation
                  Container(
                    padding: const EdgeInsets.all(20),
                    decoration: BoxDecoration(
                      color: Colors.white,
                      borderRadius:
                          BorderRadius.circular(22),
                      border: Border.all(
                        color: const Color(0xFFCCE6D3),
                        width: 2,
                      ),
                    ),
                    child: Column(
                      crossAxisAlignment:
                          CrossAxisAlignment.start,
                      children: [
                        const Text(
                          '📚 Jom Belajar!',
                          style: TextStyle(
                            fontSize: 21,
                            fontWeight: FontWeight.w900,
                            color: AppColors.darkGreen,
                          ),
                        ),

                        const SizedBox(height: 12),

                        Text(
                          content.explanation,
                          style: const TextStyle(
                            fontSize: 16,
                            height: 1.6,
                            color: AppColors.text,
                          ),
                        ),
                      ],
                    ),
                  ),

                  const SizedBox(height: 25),

                  const Text(
                    '🔊 Listen and Repeat',
                    style: TextStyle(
                      fontSize: 22,
                      fontWeight: FontWeight.w900,
                      color: AppColors.text,
                    ),
                  ),

                  const SizedBox(height: 6),

                  const Text(
                    'Tekan butang speaker untuk mendengar sebutan.',
                    style: TextStyle(
                      fontSize: 14,
                      color: Colors.black54,
                    ),
                  ),

                  const SizedBox(height: 18),

                  // Interactive pronunciation examples
                  ...List.generate(
                    content.examples.length,
                    (index) {
                      final parts = _splitExample(
                        content.examples[index],
                      );

                      return PronunciationCard(
                        number: index + 1,
                        englishText: parts[0],
                        malayText: parts[1],
                        onSpeak: () => _speak(parts[0]),
                      );
                    },
                  ),

                  // Stop audio button
                  OutlinedButton.icon(
                    onPressed: () async {
                      await _tts.stop();
                    },
                    icon: const Icon(
                      Icons.stop_circle_outlined,
                    ),
                    label: const Text('Stop Audio'),
                  ),

                  const SizedBox(height: 20),

                  // Learning tip
                  Container(
                    padding: const EdgeInsets.all(18),
                    decoration: BoxDecoration(
                      color: const Color(0xFFFFE9B5),
                      borderRadius:
                          BorderRadius.circular(20),
                    ),
                    child: const Column(
                      crossAxisAlignment:
                          CrossAxisAlignment.start,
                      children: [
                        Text(
                          '🌟 Explorer Tip',
                          style: TextStyle(
                            fontSize: 17,
                            fontWeight: FontWeight.w900,
                          ),
                        ),

                        SizedBox(height: 8),

                        Text(
                          'Dengar sebutan dan cuba sebut '
                          'semula dengan kuat. Jangan '
                          'malu kalau salah bah!',
                          style: TextStyle(
                            fontSize: 14,
                            height: 1.5,
                          ),
                        ),
                      ],
                    ),
                  ),
                ],
              ),
            ),

            // Start quiz button
            Padding(
              padding: const EdgeInsets.all(18),
              child: SizedBox(
                width: double.infinity,
                child: FilledButton.icon(
                  onPressed: () async {
                    await _tts.stop();

                    if (!context.mounted) return;

                    Navigator.push(
                      context,
                      MaterialPageRoute(
                        builder: (context) => LessonScreen(
                          title: widget.title,
                          onComplete:
                              widget.onLessonComplete,
                        ),
                      ),
                    );
                  },
                  icon: const Icon(
                    Icons.play_arrow_rounded,
                    size: 27,
                  ),
                  label: const Padding(
                    padding: EdgeInsets.all(12),
                    child: Text(
                      'START QUIZ',
                      style: TextStyle(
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
}
