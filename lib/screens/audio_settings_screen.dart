
import 'package:flutter/material.dart';
import '../services/tts_service.dart';
import '../theme/app_theme.dart';
import '../widget/mascot_widget.dart';

class AudioSettingsScreen extends StatefulWidget {
  const AudioSettingsScreen({super.key});

  @override
  State<AudioSettingsScreen> createState() =>
      _AudioSettingsScreenState();
}

class _AudioSettingsScreenState
    extends State<AudioSettingsScreen> {

  final TtsService _tts = TtsService();

  bool _busy = false;

  Future<void> _updateSettings(
    Future<void> Function() action,
  ) async {
    if (_busy) return;

    setState(() {
      _busy = true;
    });

    try {
      await action();
    } catch (error) {
      if (!mounted) return;

      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text('Unable to update audio settings.'),
        ),
      );
    } finally {
      if (mounted) {
        setState(() {
          _busy = false;
        });
      }
    }
  }

  @override
  void dispose() {
    _tts.stop();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFFFFBF0),

      appBar: AppBar(
        title: const Text('Audio Settings'),
        backgroundColor: AppColors.darkGreen,
        foregroundColor: Colors.white,
      ),

      body: SafeArea(
        child: ListView(
          padding: const EdgeInsets.all(18),
          children: [

            // Header banner
            Container(
              padding: const EdgeInsets.all(20),
              decoration: BoxDecoration(
                color: AppColors.primary,
                borderRadius: BorderRadius.circular(24),
              ),
              child: const Row(
                children: [
                  Expanded(
                    child: Column(
                      crossAxisAlignment:
                          CrossAxisAlignment.start,
                      children: [
                        Text(
                          'Listen Your Way!',
                          style: TextStyle(
                            fontSize: 25,
                            fontWeight: FontWeight.w900,
                            color: Colors.white,
                          ),
                        ),

                        SizedBox(height: 8),

                        Text(
                          'Belajar ikut kelajuan kamu bah!',
                          style: TextStyle(
                            fontSize: 14,
                            color: Colors.white,
                          ),
                        ),
                      ],
                    ),
                  ),

                  MascotWidget(size: 100),
                ],
              ),
            ),

            const SizedBox(height: 25),

            const Text(
              'Pronunciation Speed',
              style: TextStyle(
                fontSize: 21,
                fontWeight: FontWeight.w900,
              ),
            ),

            const SizedBox(height: 15),

            // Speed selection
            Row(
              children: [
                Expanded(
                  child: _speedCard(
                    emoji: '🐢',
                    title: 'Slow',
                    description: 'Easy to follow',
                    selected: _tts.isSlowMode,
                    onTap: () {
                      _updateSettings(
                        () => _tts.setSlowMode(true),
                      );
                    },
                  ),
                ),

                const SizedBox(width: 14),

                Expanded(
                  child: _speedCard(
                    emoji: '🐇',
                    title: 'Normal',
                    description: 'Natural pace',
                    selected: !_tts.isSlowMode,
                    onTap: () {
                      _updateSettings(
                        () => _tts.setSlowMode(false),
                      );
                    },
                  ),
                ),
              ],
            ),

            const SizedBox(height: 25),

            // Volume control
            Container(
              padding: const EdgeInsets.all(18),
              decoration: BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.circular(22),
              ),
              child: Column(
                children: [
                  Row(
                    mainAxisAlignment:
                        MainAxisAlignment.spaceBetween,
                    children: [
                      const Text(
                        'Audio Volume',
                        style: TextStyle(
                          fontSize: 18,
                          fontWeight: FontWeight.w900,
                        ),
                      ),

                      Text(
                        '${(_tts.volume * 100).round()}%',
                        style: const TextStyle(
                          fontWeight: FontWeight.bold,
                          color: AppColors.darkGreen,
                        ),
                      ),
                    ],
                  ),

                  Row(
                    children: [
                      const Icon(Icons.volume_down_rounded),

                      Expanded(
                        child: Slider(
                          value: _tts.volume,
                          min: 0.0,
                          max: 1.0,
                          divisions: 10,
                          activeColor: AppColors.primary,
                          onChanged: _busy
                              ? null
                              : (value) {
                                  _updateSettings(
                                    () => _tts.setVolume(value),
                                  );
                                },
                        ),
                      ),

                      const Icon(Icons.volume_up_rounded),
                    ],
                  ),
                ],
              ),
            ),

            const SizedBox(height: 25),

            // Audio preview
            Container(
              padding: const EdgeInsets.all(20),
              decoration: BoxDecoration(
                color: const Color(0xFFFFE9B5),
                borderRadius: BorderRadius.circular(22),
              ),
              child: Column(
                children: [
                  const Text(
                    '🔊 Try Your Voice Settings',
                    style: TextStyle(
                      fontSize: 19,
                      fontWeight: FontWeight.w900,
                    ),
                  ),

                  const SizedBox(height: 15),

                  const Text(
                    "Welcome to Sabah! "
                    "Let's learn English together.",
                    textAlign: TextAlign.center,
                    style: TextStyle(
                      fontSize: 17,
                      height: 1.5,
                    ),
                  ),

                  const SizedBox(height: 20),

                  ValueListenableBuilder<bool>(
                    valueListenable: _tts.isSpeaking,
                    builder: (context, speaking, child) {
                      return FilledButton.icon(
                        onPressed: _busy
                            ? null
                            : () {
                                _updateSettings(
                                  () async {
                                    if (speaking) {
                                      await _tts.stop();
                                    } else {
                                      await _tts.speak(
                                        "Welcome to Sabah! "
                                        "Let's learn English "
                                        "together.",
                                      );
                                    }
                                  },
                                );
                              },
                        icon: Icon(
                          speaking
                              ? Icons.stop_rounded
                              : Icons.volume_up_rounded,
                        ),
                        label: Text(
                          speaking
                              ? 'STOP AUDIO'
                              : 'PLAY SAMPLE',
                        ),
                      );
                    },
                  ),
                ],
              ),
            ),

            const SizedBox(height: 20),

            OutlinedButton.icon(
              onPressed: _busy
                  ? null
                  : () {
                      _updateSettings(
                        _tts.resetSettings,
                      );
                    },
              icon: const Icon(Icons.restart_alt_rounded),
              label: const Text('Reset to Default'),
            ),
          ],
        ),
      ),
    );
  }

  Widget _speedCard({
    required String emoji,
    required String title,
    required String description,
    required bool selected,
    required VoidCallback onTap,
  }) {
    return GestureDetector(
      onTap: _busy ? null : onTap,
      child: AnimatedContainer(
        duration: const Duration(milliseconds: 200),
        padding: const EdgeInsets.all(18),
        decoration: BoxDecoration(
          color: selected
              ? const Color(0xFFD8F7DF)
              : Colors.white,
          borderRadius: BorderRadius.circular(22),
          border: Border.all(
            color: selected
                ? AppColors.primary
                : const Color(0xFFDCE8E4),
            width: 3,
          ),
        ),
        child: Column(
          children: [
            Text(
              emoji,
              style: const TextStyle(fontSize: 48),
            ),

            const SizedBox(height: 10),

            Text(
              title,
              style: const TextStyle(
                fontSize: 20,
                fontWeight: FontWeight.w900,
              ),
            ),

            const SizedBox(height: 5),

            Text(
              description,
              textAlign: TextAlign.center,
              style: const TextStyle(fontSize: 12),
            ),

            const SizedBox(height: 12),

            Icon(
              selected
                  ? Icons.check_circle_rounded
                  : Icons.radio_button_unchecked,
              color: selected
                  ? AppColors.primary
                  : Colors.grey,
            ),
          ],
        ),
      ),
    );
  }
}
  