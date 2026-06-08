import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../providers/game_controller.dart';
import '../utils/constants.dart';
import 'neon_text.dart';

class PauseOverlay extends ConsumerWidget {
  const PauseOverlay({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final gameState = ref.watch(gameControllerProvider);
    final gameController = ref.read(gameControllerProvider.notifier);

    return Container(
      color: Colors.black.withValues(alpha: 0.8),
      child: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            NeonText(text: 'PAUSED', color: neonMagenta, fontSize: 24),
            const SizedBox(height: 32),
            NeonText(
              text: 'Score: ${gameState.score}',
              color: neonCyan,
              fontSize: 14,
            ),
            NeonText(
              text: 'Level: ${gameState.level}',
              color: neonLime,
              fontSize: 14,
            ),
            const SizedBox(height: 32),
            _MenuButton(
              text: 'RESUME',
              color: neonCyan,
              onPressed: () {
                gameController.resume();
                Navigator.of(context).pop();
              },
            ),
            const SizedBox(height: 16),
            _MenuButton(
              text: 'RESTART',
              color: neonOrange,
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
              color: neonRed,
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
