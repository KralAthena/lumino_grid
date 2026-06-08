import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../providers/game_controller.dart';
import '../utils/constants.dart';
import 'neon_text.dart';

class GameHUD extends ConsumerWidget {
  const GameHUD({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final score = ref.watch(gameControllerProvider.select((s) => s.score));
    final level = ref.watch(gameControllerProvider.select((s) => s.level));
    final linesToNextLevel = ref.watch(
      gameControllerProvider.select((s) => s.linesToNextLevel),
    );
    final highScore = ref.watch(
      gameControllerProvider.select((s) => s.highScore),
    );
    final isPaused = ref.watch(
      gameControllerProvider.select((s) => s.isPaused),
    );
    final gameController = ref.read(gameControllerProvider.notifier);

    return SafeArea(
      child: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          children: [
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    const NeonText(
                      text: 'SCORE',
                      color: neonCyan,
                      fontSize: 10,
                    ),
                    NeonText(text: '$score', color: Colors.white, fontSize: 14),
                  ],
                ),
                Column(
                  crossAxisAlignment: CrossAxisAlignment.center,
                  children: [
                    NeonText(
                      text: 'LEVEL $level',
                      color: neonMagenta,
                      fontSize: 12,
                    ),
                    const SizedBox(height: 4),
                    NeonText(
                      text: 'Lines: $linesToNextLevel',
                      color: neonLime,
                      fontSize: 10,
                    ),
                  ],
                ),
                Column(
                  crossAxisAlignment: CrossAxisAlignment.end,
                  children: [
                    NeonText(
                      text: 'HIGH: $highScore',
                      color: neonYellow,
                      fontSize: 8,
                    ),
                    const SizedBox(height: 8),
                    IconButton(
                      icon: Icon(
                        isPaused ? Icons.play_arrow : Icons.pause,
                        color: neonCyan,
                      ),
                      onPressed: () {
                        if (isPaused) {
                          gameController.resume();
                        } else {
                          gameController.pause();
                        }
                      },
                    ),
                  ],
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}
