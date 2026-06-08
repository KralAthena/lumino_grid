import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../providers/game_controller.dart';
import '../utils/constants.dart';
import 'neon_text.dart';

class GameOverOverlay extends ConsumerWidget {
  const GameOverOverlay({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final gameState = ref.watch(gameControllerProvider);
    final gameController = ref.read(gameControllerProvider.notifier);
    final isNewHighScore = gameState.score >= gameState.highScore;

    return Container(
      color: Colors.black.withValues(alpha: 0.9),
      child: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            NeonText(text: 'GAME OVER', color: neonRed, fontSize: 28),
            const SizedBox(height: 32),
            if (isNewHighScore) ...[
              NeonText(
                text: 'NEW HIGH SCORE!',
                color: neonYellow,
                fontSize: 16,
              ),
              const SizedBox(height: 16),
            ],
            NeonText(
              text: 'Score: ${gameState.score}',
              color: neonCyan,
              fontSize: 16,
            ),
            NeonText(
              text: 'Level: ${gameState.level}',
              color: neonLime,
              fontSize: 14,
            ),
            const SizedBox(height: 32),
            _MenuButton(
              text: 'TRY AGAIN',
              color: neonCyan,
              onPressed: () async {
                await gameController.restart();
                if (context.mounted) {
                  Navigator.of(context).pop();
                }
              },
            ),
            const SizedBox(height: 16),
            _MenuButton(
              text: 'MAIN MENU',
              color: neonMagenta,
              onPressed: () {
                Navigator.of(context).popUntil((route) => route.isFirst);
              },
            ),
          ],
        ),
      ),
    );
  }
}

class _MenuButton extends StatelessWidget {
  final String text;
  final Color color;
  final VoidCallback onPressed;

  const _MenuButton({
    required this.text,
    required this.color,
    required this.onPressed,
  });

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onPressed,
      child: Container(
        padding: const EdgeInsets.symmetric(horizontal: 32, vertical: 16),
        decoration: BoxDecoration(
          border: Border.all(color: color, width: 2),
          borderRadius: BorderRadius.circular(8),
          boxShadow: [
            BoxShadow(
              color: color.withValues(alpha: 0.5),
              blurRadius: 10,
              spreadRadius: 2,
            ),
          ],
        ),
        child: NeonText(text: text, color: color, fontSize: 12),
      ),
    );
  }
}
