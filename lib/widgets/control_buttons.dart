import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../providers/game_controller.dart';
import '../utils/constants.dart';

class ControlButtons extends ConsumerWidget {
  const ControlButtons({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final gameController = ref.read(gameControllerProvider.notifier);

    return SafeArea(
      child: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Row(
          mainAxisAlignment: MainAxisAlignment.spaceEvenly,
          children: [
            _ControlButton(
              icon: Icons.arrow_back,
              color: neonCyan,
              onPressed: () => gameController.moveLeft(),
            ),

            _ControlButton(
              icon: Icons.arrow_forward,
              color: neonCyan,
              onPressed: () => gameController.moveRight(),
            ),

            _ControlButton(
              icon: Icons.rotate_right,
              color: neonMagenta,
              onPressed: () => gameController.rotate(),
            ),

            _ControlButton(
              icon: Icons.arrow_downward,
              color: neonOrange,
              onPressed: () => gameController.hardDrop(),
            ),
          ],
        ),
      ),
    );
  }
}

class _ControlButton extends StatefulWidget {
  final IconData icon;
  final Color color;
  final VoidCallback onPressed;

  const _ControlButton({
    required this.icon,
    required this.color,
    required this.onPressed,
  });

  @override
  State<_ControlButton> createState() => _ControlButtonState();
}

class _ControlButtonState extends State<_ControlButton> {
  bool _isPressed = false;

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTapDown: (_) {
        setState(() => _isPressed = true);
        widget.onPressed();
      },
      onTapUp: (_) => setState(() => _isPressed = false),
      onTapCancel: () => setState(() => _isPressed = false),
      child: AnimatedContainer(
        duration: const Duration(milliseconds: 100),
        width: 56,
        height: 56,
        decoration: BoxDecoration(
          color: widget.color.withValues(alpha: _isPressed ? 0.3 : 0.1),
          border: Border.all(color: widget.color, width: 2),
          borderRadius: BorderRadius.circular(8),
        ),
        child: Icon(widget.icon, color: widget.color, size: 28),
      ),
    );
  }
}
