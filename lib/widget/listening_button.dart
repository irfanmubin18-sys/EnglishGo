
import 'package:flutter/material.dart';
import '../theme/app_theme.dart';
import '../services/tts_service.dart';

class ListeningButton extends StatelessWidget {
  final VoidCallback onTap;
  final bool hasListened;

  const ListeningButton({
    super.key,
    required this.onTap,
    required this.hasListened,
  });

  @override
  Widget build(BuildContext context) {
    return ValueListenableBuilder<bool>(
      valueListenable: TtsService().isSpeaking,
      builder: (context, speaking, child) {
        return Column(
          children: [
            // Speaker button
            Semantics(
              button: true,
              label: 'Play pronunciation',
              child: GestureDetector(
                onTap: onTap,
                child: AnimatedContainer(
                  duration: const Duration(milliseconds: 200),
                  width: 100,
                  height: 100,
                  decoration: BoxDecoration(
                    color: speaking
                        ? AppColors.darkGreen
                        : AppColors.primary,
                    shape: BoxShape.circle,
                    boxShadow: const [
                      BoxShadow(
                        color: AppColors.darkGreen,
                        offset: Offset(0, 7),
                        blurRadius: 0,
                      ),
                    ],
                  ),
                  child: AnimatedSwitcher(
                    duration: const Duration(milliseconds: 200),
                    child: Icon(
                      speaking
                          ? Icons.graphic_eq_rounded
                          : Icons.volume_up_rounded,
                      key: ValueKey(speaking),
                      color: Colors.white,
                      size: 52,
                    ),
                  ),
                ),
              ),
            ),

            const SizedBox(height: 18),

            // Playback status
            Text(
              speaking
                  ? 'Playing Audio...'
                  : hasListened
                      ? 'Listen Again'
                      : 'Tap to Listen',
              style: const TextStyle(
                fontSize: 17,
                fontWeight: FontWeight.w900,
                color: AppColors.darkGreen,
              ),
            ),

            const SizedBox(height: 6),

            const Text(
              'Dengar baik-baik bah!',
              style: TextStyle(
                fontSize: 13,
                color: Colors.black54,
              ),
            ),
          ],
        );
      },
    );
  }
}
