
import 'package:flutter/material.dart';
import '../theme/app_theme.dart';
import 'audio_settings_screen.dart'; 

class ProfileScreen extends StatelessWidget {
  const ProfileScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.background,
      body: SafeArea(
        child: ListView(
          padding: const EdgeInsets.all(20),
          children: [
            const Text(
              'My Profile 🐒',
              style: TextStyle(
                fontSize: 27,
                fontWeight: FontWeight.w800,
                color: AppColors.text,
              ),
            ),

            const SizedBox(height: 25),

            // Explorer profile
            Container(
              padding: const EdgeInsets.all(25),
              decoration: BoxDecoration(
                color: const Color(0xFFDFF6EA),
                borderRadius: BorderRadius.circular(26),
              ),
              child: const Column(
                children: [
                  CircleAvatar(
                    radius: 50,
                    backgroundColor: Colors.white,
                    child: Text(
                      '🐒',
                      style: TextStyle(fontSize: 55),
                    ),
                  ),
                  SizedBox(height: 16),
                  Text(
                    'Little Explorer',
                    style: TextStyle(
                      fontSize: 24,
                      fontWeight: FontWeight.w800,
                      color: AppColors.darkGreen,
                    ),
                  ),
                  SizedBox(height: 8),
                  Text(
                    'EnglishGO Adventurer',
                    style: TextStyle(
                      fontSize: 15,
                      color: AppColors.darkGreen,
                    ),
                  ),
                ],
              ),
            ),

            const SizedBox(height: 28),

            const Text(
              'About My Adventure',
              style: TextStyle(
                fontSize: 21,
                fontWeight: FontWeight.w800,
                color: AppColors.text,
              ),
            ),

            const SizedBox(height: 15),

            _infoCard(
              '📚',
              'Learning Level',
              'Beginner Explorer',
              const Color(0xFFE5EEFF),
            ),

            _infoCard(
              '🏔️',
              'My Learning World',
              'Sabah, Malaysia',
              const Color(0xFFE3F7EC),
            ),

            _infoCard(
              '🎯',
              'Learning Goal',
              'Learn English every day!',
              const Color(0xFFFFF1D5),
            ),


const SizedBox(height: 18),

const Text(
  'Settings',
  style: TextStyle(
    fontSize: 21,
    fontWeight: FontWeight.w900,
  ),
),

const SizedBox(height: 12),

Card(
  child: ListTile(
    contentPadding: const EdgeInsets.all(12),

    leading: Container(
      width: 48,
      height: 48,
      decoration: BoxDecoration(
        color: const Color(0xFFD8F7DF),
        borderRadius: BorderRadius.circular(14),
      ),
      child: const Icon(
        Icons.headphones_rounded,
        color: Color(0xFF168A55),
      ),
    ),

    title: const Text(
      'Audio Settings',
      style: TextStyle(
        fontWeight: FontWeight.w900,
      ),
    ),

    subtitle: const Text(
      'Pronunciation speed and volume',
    ),

    trailing: const Icon(
      Icons.arrow_forward_ios_rounded,
      size: 18,
    ),

    onTap: () {
      Navigator.push(
        context,
        MaterialPageRoute(
          builder: (context) =>
              const AudioSettingsScreen(),
        ),
      );
    },
  ),
),


            const SizedBox(height: 25),

            const Text(
              'About EnglishGO',
              style: TextStyle(
                fontSize: 21,
                fontWeight: FontWeight.w800,
                color: AppColors.text,
              ),
            ),

            const SizedBox(height: 12),

            Container(
              padding: const EdgeInsets.all(20),
              decoration: BoxDecoration(
                color: AppColors.white,
                borderRadius: BorderRadius.circular(22),
              ),
              child: const Text(
                'EnglishGO helps young learners improve '
                'their English through fun lessons, quizzes, '
                'and Sabah-inspired learning activities.',
                style: TextStyle(
                  fontSize: 15,
                  height: 1.6,
                  color: AppColors.text,
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _infoCard(
    String emoji,
    String title,
    String value,
    Color color,
  ) {
    return Container(
      margin: const EdgeInsets.only(bottom: 12),
      padding: const EdgeInsets.all(18),
      decoration: BoxDecoration(
        color: color,
        borderRadius: BorderRadius.circular(20),
      ),
      child: Row(
        children: [
          Text(
            emoji,
            style: const TextStyle(fontSize: 30),
          ),
          const SizedBox(width: 15),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  title,
                  style: const TextStyle(
                    fontSize: 14,
                    color: Colors.black54,
                  ),
                ),
                const SizedBox(height: 5),
                Text(
                  value,
                  style: const TextStyle(
                    fontSize: 17,
                    fontWeight: FontWeight.w800,
                    color: AppColors.text,
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
