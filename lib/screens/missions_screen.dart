import 'dart:async';
import 'package:flutter/material.dart';
import '../services/progress_service.dart';
import '../widget/mascot_widget.dart';

class MissionsScreen extends StatefulWidget {
  final bool active;
  final VoidCallback onLearn;
  const MissionsScreen({super.key, required this.active, required this.onLearn});

  @override
  State<MissionsScreen> createState() => _MissionsScreenState();
}

class _MissionsScreenState extends State<MissionsScreen> {
  final service = ProgressService();
  static const green = Color(0xFF155D4A);
  late final Timer timer;

  @override
  void initState() {
    super.initState();
    timer = Timer.periodic(const Duration(minutes: 1), (_) {
      if (widget.active) setState(() {});
    });
  }

  @override
  void dispose() {
    timer.cancel();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final tasks = service.missions;
    final coins = service.coins;
    final heading = Theme.of(context).textTheme.titleLarge;
    return Scaffold(
      backgroundColor: const Color(0xFFFFFBED),
      body: SafeArea(
        child: Center(
          child: ConstrainedBox(
            constraints: const BoxConstraints(maxWidth: 600),
            child: ListView(
              padding: const EdgeInsets.all(16),
              children: [
                Container(
                  decoration: BoxDecoration(color: green, borderRadius: BorderRadius.circular(26)),
                  padding: const EdgeInsets.all(18),
                  child: Row(children: [
                    Expanded(child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        const Text('My Missions', style: TextStyle(
                          color: Colors.white, fontSize: 24, fontWeight: FontWeight.w900)),
                        const SizedBox(height: 10),
                        Text('🪙 $coins coins\n🔥 ${service.streak} day streak',
                            style: const TextStyle(color: Colors.white, fontSize: 17, height: 1.6)),
                      ],
                    )),
                    const MascotWidget(size: 84),
                  ]),
                ),
                if (service.saveFailed)
                  const Text('Local storage unavailable. Progress may be lost on restart.'),
                const SizedBox(height: 16),
                Text('Sabah collection', style: heading),
                const Text('Collect coins to unlock a souvenir. You keep your coins!'),
                const SizedBox(height: 12),
                Wrap(spacing: 8, runSpacing: 8, children: [
                  _souvenir('🌺 Rafflesia', 20),
                  _souvenir('🐢 Semporna', 60),
                  _souvenir('🏔️ Kinabalu', 120),
                ]),
                for (var i = 0; i < tasks.length; i++) ...[
                  if (i == 0 || i == 2 || i == 3)
                    Padding(
                      padding: const EdgeInsets.only(top: 22, bottom: 8),
                      child: Text(i == 0 ? 'Today' : i == 2 ? 'This week' : 'Milestones',
                          style: heading),
                    ),
                  _card(tasks[i]),
                ],
                const SizedBox(height: 15),
                FilledButton.icon(
                  style: FilledButton.styleFrom(backgroundColor: green),
                  onPressed: widget.onLearn,
                  icon: const Icon(Icons.map_rounded),
                  label: const Text('Jom belajar bah!'),
                ),
                const SizedBox(height: 12),
                const Text('Claim daily rewards before midnight and weekly rewards before Monday (Sabah time).'),
              ],
            ),
          ),
        ),
      ),
    );
  }

  Widget _souvenir(String name, int cost) {
    final open = service.coins >= cost;
    return Chip(
      backgroundColor: open ? const Color(0xFFFFE8A1) : Colors.white,
      label: Text(open ? '✓ $name' : '🔒 $name · $cost'),
    );
  }

  Widget _card(Mission task) {
    final claimed = service.claimed(task.id);
    final ready = task.target > 0 && task.count >= task.target;
    final count = task.count.clamp(0, task.target);
    return Card(
      margin: const EdgeInsets.only(bottom: 10),
      color: claimed ? const Color(0xFFDCF5E5) : Colors.white,
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
          Text(task.name, style: const TextStyle(
              color: green, fontWeight: FontWeight.w900, fontSize: 18)),
          Text(task.task),
          const SizedBox(height: 12),
          LinearProgressIndicator(
            minHeight: 9,
            borderRadius: BorderRadius.circular(10),
            color: green,
            backgroundColor: const Color(0xFFE1EDE5),
            value: task.target == 0 ? 0.0 : count / task.target,
          ),
          const SizedBox(height: 10),
          Wrap(spacing: 16, runSpacing: 6, crossAxisAlignment: WrapCrossAlignment.center, children: [
            Text('$count/${task.target}    🪙 +${task.coins}'),
            FilledButton(
              style: FilledButton.styleFrom(backgroundColor: green),
              onPressed: !ready || claimed ? null : () {
                final amount = service.claim(task.id);
                if (amount == 0) return;
                ScaffoldMessenger.of(context).showSnackBar(
                  SnackBar(content: Text('Bagus bah! +$amount coins')),
                );
              },
              child: Text(claimed ? 'Claimed ✓' : ready ? 'Claim' : 'In progress'),
            ),
          ]),
        ]),
      ),
    );
  }
}
