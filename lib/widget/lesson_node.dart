import 'package:flutter/material.dart';
import 'adventure_path.dart';

class LessonNode extends StatelessWidget {
  final String title;
  final String emoji;
  final int number;
  final int stars;
  final bool completed;
  final bool suggested;
  final VoidCallback onTap;

  const LessonNode({
    super.key,
    required this.title,
    required this.emoji,
    required this.number,
    required this.stars,
    required this.completed,
    required this.suggested,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    const ink = Color(0xFF144E48);
    final color = completed
        ? const Color(0xFF18805F)
        : suggested ? const Color(0xFFFFC53F) : const Color(0xFF327CA4);
    final status = completed ? 'Done' : suggested ? 'Up next' : 'Start';
    return Semantics(
      label: 'Lesson $number. $title. $status. $stars of 3 stars.',
      button: true,
      excludeSemantics: true,
      onTap: onTap,
      child: Material(
        color: Colors.transparent,
        child: InkWell(
          onTap: onTap,
          borderRadius: BorderRadius.circular(24),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              Stack(
                children: [
                  AnimatedContainer(
                    duration: const Duration(milliseconds: 250),
                    width: AdventurePath.radius * 2,
                    height: AdventurePath.radius * 2,
                    alignment: Alignment.center,
                    decoration: BoxDecoration(
                      color: color,
                      shape: BoxShape.circle,
                      border: Border.all(color: Colors.white, width: 4),
                      boxShadow: const [BoxShadow(color: Color(0x55245039), offset: Offset(0, 5))],
                    ),
                    child: Text(emoji, textScaler: TextScaler.noScaling,
                        style: const TextStyle(fontSize: 33)),
                  ),
                  Positioned(
                    right: 0,
                    bottom: 0,
                    child: CircleAvatar(
                      radius: 13,
                      backgroundColor: Colors.white,
                      child: Icon(completed ? Icons.check : Icons.play_arrow,
                          size: 20, color: ink),
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 9),
              Container(
                width: double.infinity,
                padding: const EdgeInsets.all(9),
                decoration: BoxDecoration(
                  color: Colors.white,
                  borderRadius: BorderRadius.circular(18),
                  border: Border.all(color: color, width: 2),
                ),
                child: Column(
                  children: [
                    Text('$number. $title', textAlign: TextAlign.center,
                        style: const TextStyle(color: ink, fontWeight: FontWeight.w900)),
                    Wrap(
                      children: List.generate(3, (i) => Icon(
                        i < stars ? Icons.star_rounded : Icons.star_outline_rounded,
                        color: i < stars ? const Color(0xFFDA8A00) : Colors.blueGrey,
                        size: 23,
                      )),
                    ),
                    Text(status, style: const TextStyle(color: ink, fontWeight: FontWeight.bold)),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
