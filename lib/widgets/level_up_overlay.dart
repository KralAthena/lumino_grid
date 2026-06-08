import 'package:flutter/material.dart';
import 'package:flutter_animate/flutter_animate.dart';
import '../utils/constants.dart';
import 'neon_text.dart';

class LevelUpOverlay extends StatelessWidget {
  final int level;

  const LevelUpOverlay({super.key, required this.level});

  @override
  Widget build(BuildContext context) {
    return IgnorePointer(
          child: Center(
            child: NeonText(
              text: 'LEVEL $level',
              color: neonYellow,
              fontSize: 32,
            ),
          ),
        )
        .animate()
        .fadeIn(duration: 300.ms)
        .scale(begin: const Offset(0.5, 0.5), duration: 300.ms)
        .then()
        .fadeOut(duration: 300.ms)
        .scale(
          begin: const Offset(1.0, 1.0),
          end: const Offset(1.2, 1.2),
          duration: 300.ms,
        );
  }
}
