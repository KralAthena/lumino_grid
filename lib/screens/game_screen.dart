import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../providers/game_controller.dart';
import '../utils/constants.dart';
import '../widgets/game_board.dart';
import '../widgets/game_hud.dart';
import '../widgets/control_buttons.dart';
import '../widgets/pause_overlay.dart';
import '../widgets/game_over_overlay.dart';
import '../widgets/level_up_overlay.dart';
import '../widgets/neon_background.dart';
import '../services/audio_service.dart';

class GameScreen extends ConsumerStatefulWidget {
  const GameScreen({super.key});

  @override
  ConsumerState<GameScreen> createState() => _GameScreenState();
}

class _GameScreenState extends ConsumerState<GameScreen> {
  int? _lastLevel;

  @override
  void initState() {
    super.initState();
    SystemChrome.setPreferredOrientations([
      DeviceOrientation.portraitUp,
      DeviceOrientation.portraitDown,
    ]);
    AudioService().playMusic('assets/audio/music/background_loop.mp3');
  }

  @override
  void dispose() {
    AudioService().stopMusic();
    SystemChrome.setPreferredOrientations([
      DeviceOrientation.portraitUp,
      DeviceOrientation.portraitDown,
      DeviceOrientation.landscapeLeft,
      DeviceOrientation.landscapeRight,
    ]);
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final isPaused = ref.watch(
      gameControllerProvider.select((s) => s.isPaused),
    );
    final isGameOver = ref.watch(
      gameControllerProvider.select((s) => s.isGameOver),
    );
    final level = ref.watch(gameControllerProvider.select((s) => s.level));

    if (_lastLevel != null && level > _lastLevel!) {
      WidgetsBinding.instance.addPostFrameCallback((_) {
        if (!mounted) return;
        final navigator = Navigator.of(context);
        showDialog(
          context: context,
          barrierColor: Colors.transparent,
          barrierDismissible: false,
          builder: (dialogContext) => LevelUpOverlay(level: level),
        );
        Future.delayed(const Duration(seconds: 2), () {
          if (mounted && navigator.canPop()) {
            navigator.pop();
          }
        });
      });
    }
    _lastLevel = level;

    return Scaffold(
      backgroundColor: backgroundColor,
      body: Stack(
        children: [
          const NeonBackground(),
          const RepaintBoundary(child: GameHUD()),
          const Center(child: GameBoard()),
          const RepaintBoundary(
            child: Align(
              alignment: Alignment.bottomCenter,
              child: ControlButtons(),
            ),
          ),
          if (isPaused) const PauseOverlay(),
          if (isGameOver) const GameOverOverlay(),
        ],
      ),
    );
  }
}
