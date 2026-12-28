
import 'package:flutter/material.dart';
import '../theme/app_theme.dart';
import '../widget/mascot_widget.dart';
import '../widget/sabah_landscape.dart';

class HomeScreen extends StatelessWidget {
  final VoidCallback onStartLearning;

  const HomeScreen({
    super.key,
    required this.onStartLearning,
  });

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFFFFBF0),
      body: SafeArea(
        child: ListView(
          padding: const EdgeInsets.all(18),
          children: [
            // Welcome header
            Row(
              children: [
                const Expanded(
                  child: Column(
                    crossAxisAlignment:
                        CrossAxisAlignment.start,
                    children: [
                      Text(
                        'ENGLISHGO',
                        style: TextStyle(
                          color: AppColors.primary,
                          fontWeight: FontWeight.w900,
                          fontSize: 14,
                          letterSpacing: 2,
                        ),
                      ),
                      SizedBox(height: 8),
                      Text(
                        'Hello, Explorer! 👋',
                        style: TextStyle(
                          fontSize: 25,
                          fontWeight: FontWeight.w900,
                          color: AppColors.text,
                        ),
                      ),
                      SizedBox(height: 5),
                      Text(
                        'Jom belajar English bah!',
                        style: TextStyle(
                          color: Colors.black54,
                          fontSize: 14,
                        ),
                      ),
                    ],
                  ),
                ),
                Container(
                  padding: const EdgeInsets.all(10),
                  decoration: BoxDecoration(
                    color: const Color(0xFFFFE8A0),
                    borderRadius: BorderRadius.circular(18),
                  ),
                  child: const Icon(
                    Icons.stars_rounded,
                    color: Color(0xFFFF9800),
                    size: 30,
                  ),
                ),
              ],
            ),

            const SizedBox(height: 22),

            // Illustrated adventure banner
            SizedBox(
              height: 300,
              child: ClipRRect(
                borderRadius: BorderRadius.circular(28),
                child: Stack(
                  children: [
                    const Positioned.fill(
                      child: SabahLandscape(),
                    ),

                    // Mascot
                    const Positioned(
                      right: 0,
                      bottom: 38,
                      child: MascotWidget(size: 165),
                    ),

                    // Text and CTA
                    Positioned(
                      left: 20,
                      top: 24,
                      right: 125,
                      child: Column(
                        crossAxisAlignment:
                            CrossAxisAlignment.start,
                        children: [
                          const Text(
                            'Sabah English\nAdventure!',
                            style: TextStyle(
                              fontSize: 26,
                              height: 1.1,
                              fontWeight: FontWeight.w900,
                              color: Color(0xFF125D49),
                              shadows: [
                                Shadow(
                                  color: Colors.white,
                                  blurRadius: 8,
                                ),
                              ],
                            ),
                          ),
                          const SizedBox(height: 10),
                          const Text(
                            'Explore, learn and have fun!',
                            style: TextStyle(
                              fontWeight: FontWeight.bold,
                              color: Color(0xFF125D49),
                            ),
                          ),
                        ],
                      ),
                    ),

                    Positioned(
                      left: 18,
                      bottom: 20,
                      child: _gameButton(
                        label: 'PLAY NOW',
                        icon: Icons.play_arrow_rounded,
                        onTap: onStartLearning,
                      ),
                    ),
                  ],
                ),
              ),
            ),

            const SizedBox(height: 22),

            // Adventure message
            Container(
              padding: const EdgeInsets.all(17),
              decoration: BoxDecoration(
                color: const Color(0xFFFFE9B5),
                borderRadius: BorderRadius.circular(22),
                border: Border.all(
                  color: const Color(0xFFFFC85B),
                  width: 2,
                ),
              ),
              child: const Row(
                children: [
                  Text(
                    '🌟',
                    style: TextStyle(fontSize: 35),
                  ),
                  SizedBox(width: 13),
                  Expanded(
                    child: Column(
                      crossAxisAlignment:
                          CrossAxisAlignment.start,
                      children: [
                        Text(
                          'Today is Adventure Day!',
                          style: TextStyle(
                            fontSize: 17,
                            fontWeight: FontWeight.w900,
                            color: AppColors.text,
                          ),
                        ),
                        SizedBox(height: 5),
                        Text(
                          'Complete a lesson and earn stars!',
                          style: TextStyle(
                            fontSize: 13,
                            color: AppColors.text,
                          ),
                        ),
                      ],
                    ),
                  ),
                ],
              ),
            ),

            const SizedBox(height: 28),

            const Text(
              'Choose Your Adventure 🎮',
              style: TextStyle(
                fontSize: 21,
                fontWeight: FontWeight.w900,
                color: AppColors.text,
              ),
            ),

            const SizedBox(height: 16),

            GridView.count(
              crossAxisCount: 2,
              shrinkWrap: true,
              physics: const NeverScrollableScrollPhysics(),
              crossAxisSpacing: 14,
              mainAxisSpacing: 14,
              childAspectRatio: 1.15,
              children: [
                _adventureCard(
                  'Vocabulary',
                  '📚',
                  const Color(0xFF77C9FF),
                ),
                _adventureCard(
                  'Grammar',
                  '✏️',
                  const Color(0xFFFFCD5C),
                ),
                _adventureCard(
                  'Reading',
                  '📖',
                  const Color(0xFF80DFA4),
                ),
                _adventureCard(
                  'Listening',
                  '🎧',
                  const Color(0xFFC8A7FF),
                ),
              ],
            ),

            const SizedBox(height: 24),
          ],
        ),
      ),
    );
  }

  Widget _gameButton({
    required String label,
    required IconData icon,
    required VoidCallback onTap,
  }) {
    return Container(
      decoration: BoxDecoration(
        color: const Color(0xFF138A4F),
        borderRadius: BorderRadius.circular(18),
      ),
      padding: const EdgeInsets.only(bottom: 5),
      child: Material(
        color: const Color(0xFF8BDB18),
        borderRadius: BorderRadius.circular(18),
        child: InkWell(
          onTap: onTap,
          borderRadius: BorderRadius.circular(18),
          child: Padding(
            padding: const EdgeInsets.symmetric(
              horizontal: 22,
              vertical: 14,
            ),
            child: Row(
              mainAxisSize: MainAxisSize.min,
              children: [
                Icon(icon, color: Colors.white),
                const SizedBox(width: 8),
                Text(
                  label,
                  style: const TextStyle(
                    color: Colors.white,
                    fontSize: 16,
                    fontWeight: FontWeight.w900,
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }

  Widget _adventureCard(
    String title,
    String emoji,
    Color color,
  ) {
    return Container(
      decoration: BoxDecoration(
        color: Color.lerp(color, Colors.black, 0.18),
        borderRadius: BorderRadius.circular(23),
      ),
      padding: const EdgeInsets.only(bottom: 6),
      child: Material(
        color: color,
        borderRadius: BorderRadius.circular(23),
        child: InkWell(
          onTap: onStartLearning,
          borderRadius: BorderRadius.circular(23),
          child: Padding(
            padding: const EdgeInsets.all(15),
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Text(
                  emoji,
                  style: const TextStyle(fontSize: 46),
                ),
                const SizedBox(height: 13),
                Text(
                  title,
                  textAlign: TextAlign.center,
                  style: const TextStyle(
                    fontSize: 18,
                    fontWeight: FontWeight.w900,
                    color: AppColors.text,
                  ),
                ),
                const SizedBox(height: 7),
                const Icon(
                  Icons.arrow_circle_right_rounded,
                  color: Colors.white,
                  size: 26,
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
