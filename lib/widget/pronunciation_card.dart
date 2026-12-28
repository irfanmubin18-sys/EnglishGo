
import 'package:flutter/material.dart';
import '../theme/app_theme.dart';

class PronunciationCard extends StatelessWidget {
  final int number;
  final String englishText;
  final String malayText;
  final VoidCallback onSpeak;

  const PronunciationCard({
    super.key,
    required this.number,
    required this.englishText,
    required this.malayText,
    required this.onSpeak,
  });

  @override
  Widget build(BuildContext context) {
    final colors = [
      const Color(0xFFDDEEFF),
      const Color(0xFFFFE9B5),
      const Color(0xFFD8F7DF),
      const Color(0xFFEBDFFF),
    ];

    final cardColor = colors[(number - 1) % colors.length];

    return Container(
      margin: const EdgeInsets.only(bottom: 16),
      padding: const EdgeInsets.only(bottom: 5),
      decoration: BoxDecoration(
        color: Color.lerp(cardColor, Colors.black, 0.15),
        borderRadius: BorderRadius.circular(22),
      ),
      child: Container(
        padding: const EdgeInsets.all(18),
        decoration: BoxDecoration(
          color: cardColor,
          borderRadius: BorderRadius.circular(22),
        ),
        child: Row(
          children: [
            // Example number
            Container(
              width: 42,
              height: 42,
              decoration: const BoxDecoration(
                color: Colors.white,
                shape: BoxShape.circle,
              ),
              child: Center(
                child: Text(
                  '$number',
                  style: const TextStyle(
                    fontSize: 18,
                    fontWeight: FontWeight.w900,
                    color: AppColors.darkGreen,
                  ),
                ),
              ),
            ),

            const SizedBox(width: 14),

            // English and Malay content
            Expanded(
              child: Column(
                crossAxisAlignment:
                    CrossAxisAlignment.start,
                children: [
                  Text(
                    englishText,
                    style: const TextStyle(
                      fontSize: 19,
                      fontWeight: FontWeight.w900,
                      color: AppColors.text,
                    ),
                  ),

                  if (malayText.isNotEmpty) ...[
                    const SizedBox(height: 6),
                    Text(
                      malayText,
                      style: const TextStyle(
                        fontSize: 14,
                        color: Colors.black54,
                      ),
                    ),
                  ],

                  const SizedBox(height: 8),

                  const Text(
                    'Listen and repeat!',
                    style: TextStyle(
                      fontSize: 11,
                      color: AppColors.darkGreen,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                ],
              ),
            ),

            const SizedBox(width: 10),

            // Speaker button
            IconButton.filled(
              onPressed: onSpeak,
              tooltip: 'Listen to pronunciation',
              style: IconButton.styleFrom(
                backgroundColor: AppColors.darkGreen,
                foregroundColor: Colors.white,
                minimumSize: const Size(48, 48),
              ),
              icon: const Icon(
                Icons.volume_up_rounded,
                size: 26,
              ),
            ),
          ],
        ),
      ),
    );
  }
}
