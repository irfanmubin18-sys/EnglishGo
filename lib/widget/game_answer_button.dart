
import 'package:flutter/material.dart';
import '../theme/app_theme.dart';

class GameAnswerButton extends StatelessWidget {
  final String text;
  final String letter;
  final bool selected;
  final bool answered;
  final bool correct;
  final VoidCallback? onTap;

  const GameAnswerButton({
    super.key,
    required this.text,
    required this.letter,
    required this.selected,
    required this.answered,
    required this.correct,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    Color color = Colors.white;
    Color borderColor = const Color(0xFFDCE8E4);

    if (answered) {
      if (correct) {
        color = const Color(0xFFD8F7DF);
        borderColor = AppColors.primary;
      } else if (selected) {
        color = const Color(0xFFFFE1DC);
        borderColor = AppColors.coral;
      }
    } else if (selected) {
      color = const Color(0xFFDDEEFF);
      borderColor = AppColors.blue;
    }

    return AnimatedContainer(
      duration: const Duration(milliseconds: 180),
      margin: const EdgeInsets.only(bottom: 13),
      padding: const EdgeInsets.only(bottom: 5),
      decoration: BoxDecoration(
        color: borderColor,
        borderRadius: BorderRadius.circular(20),
      ),
      child: Material(
        color: color,
        borderRadius: BorderRadius.circular(20),
        child: InkWell(
          onTap: onTap,
          borderRadius: BorderRadius.circular(20),
          child: Padding(
            padding: const EdgeInsets.symmetric(
              horizontal: 16,
              vertical: 17,
            ),
            child: Row(
              children: [
                CircleAvatar(
                  backgroundColor: Colors.white,
                  child: Text(
                    letter,
                    style: const TextStyle(
                      fontWeight: FontWeight.w900,
                      color: AppColors.text,
                    ),
                  ),
                ),
                const SizedBox(width: 14),
                Expanded(
                  child: Text(
                    text,
                    style: const TextStyle(
                      fontSize: 17,
                      fontWeight: FontWeight.w800,
                      color: AppColors.text,
                    ),
                  ),
                ),
                if (answered && correct)
                  const Icon(
                    Icons.check_circle_rounded,
                    color: AppColors.primary,
                  ),
                if (answered && selected && !correct)
                  const Icon(
                    Icons.cancel_rounded,
                    color: AppColors.coral,
                  ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
