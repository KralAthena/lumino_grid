import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../providers/game_controller.dart';
import '../utils/constants.dart';
import '../widgets/neon_text.dart';
import '../widgets/neon_background.dart';
import 'game_screen.dart';
import 'theme_store_screen.dart';
import 'settings_screen.dart';

class MainMenu extends ConsumerWidget {
  const MainMenu({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final highScore = ref.watch(
      gameControllerProvider.select((s) => s.highScore),
    );

    return Scaffold(
      backgroundColor: backgroundColor,
      body: Stack(
        children: [
          const NeonBackground(),
          SafeArea(
            child: Center(
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  const Spacer(),

                  NeonText(text: 'NEONFLOW', color: neonCyan, fontSize: 32),
                  const SizedBox(height: 8),
                  NeonText(
                    text: 'CYBER PUZZLE',
                    color: neonMagenta,
                    fontSize: 16,
                  ),
                  const Spacer(),

                  NeonText(
                    text: 'High Score: $highScore',
                    color: neonYellow,
                    fontSize: 12,
                  ),
                  const SizedBox(height: 32),

                  _MenuButton(
                    text: 'PLAY',
                    color: neonCyan,
                    onPressed: () {
                      ref.read(gameControllerProvider.notifier).restart();
                      Navigator.push(
                        context,
                        MaterialPageRoute(builder: (_) => const GameScreen()),
                      );
                    },
                  ),
                  const SizedBox(height: 16),

                  _MenuButton(
                    text: 'THEMES',
                    color: neonMagenta,
                    onPressed: () {
                      Navigator.push(
                        context,
                        MaterialPageRoute(
                          builder: (_) => const ThemeStoreScreen(),
                        ),
                      );
                    },
                  ),
                  const SizedBox(height: 16),

                  _MenuButton(
                    text: 'SETTINGS',
                    color: neonLime,
                    onPressed: () {
                      Navigator.push(
                        context,
                        MaterialPageRoute(
                          builder: (_) => const SettingsScreen(),
                        ),
                      );
                    },
                  ),
                  const Spacer(),
                ],
              ),
            ),
          ),
        ],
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
        padding: const EdgeInsets.symmetric(horizontal: 48, vertical: 20),
        decoration: BoxDecoration(
          border: Border.all(color: color, width: 3),
          borderRadius: BorderRadius.circular(12),
        ),
        child: NeonText(text: text, color: color, fontSize: 16),
      ),
    );
  }
}
