import 'package:flutter/material.dart';
import '../models/game_theme.dart';
import '../models/tetromino.dart';
import 'constants.dart';

class ThemeData {
  static GameTheme cyberNeon = GameTheme(
    id: 'cyber_neon',
    name: 'Cyber Neon',
    backgroundColor: backgroundColor,
    blockColors: {
      TetrominoType.i: neonCyan,
      TetrominoType.o: neonYellow,
      TetrominoType.t: neonMagenta,
      TetrominoType.j: neonPurple,
      TetrominoType.l: neonOrange,
      TetrominoType.s: neonLime,
      TetrominoType.z: neonRed,
    },
    isUnlocked: true,
    coinPrice: null,
  );

  static GameTheme retroClassic = GameTheme(
    id: 'retro_classic',
    name: 'Retro Classic',
    backgroundColor: const Color(0xFF0F380F),
    blockColors: {
      TetrominoType.i: const Color(0xFF9BBC0F),
      TetrominoType.o: const Color(0xFF8BAC0F),
      TetrominoType.t: const Color(0xFF306230),
      TetrominoType.j: const Color(0xFF0F380F),
      TetrominoType.l: const Color(0xFF8BAC0F),
      TetrominoType.s: const Color(0xFF9BBC0F),
      TetrominoType.z: const Color(0xFF306230),
    },
    isUnlocked: false,
    coinPrice: 100,
  );

  static GameTheme matrixGrid = GameTheme(
    id: 'matrix_grid',
    name: 'Matrix Grid',
    backgroundColor: Colors.black,
    blockColors: {
      TetrominoType.i: const Color(0xFF00FF41),
      TetrominoType.o: const Color(0xFF00CC33),
      TetrominoType.t: const Color(0xFF00FF00),
      TetrominoType.j: const Color(0xFF00AA22),
      TetrominoType.l: const Color(0xFF00FF41),
      TetrominoType.s: const Color(0xFF00CC33),
      TetrominoType.z: const Color(0xFF00FF00),
    },
    isUnlocked: false,
    coinPrice: 200,
  );

  static GameTheme sunsetTech = GameTheme(
    id: 'sunset_tech',
    name: 'Sunset Tech',
    backgroundColor: const Color(0xFF1A1A2E),
    blockColors: {
      TetrominoType.i: const Color(0xFFFF6B9D),
      TetrominoType.o: const Color(0xFFFFC93C),
      TetrominoType.t: const Color(0xFFFF9F66),
      TetrominoType.j: const Color(0xFFC44569),
      TetrominoType.l: const Color(0xFFFF6B9D),
      TetrominoType.s: const Color(0xFFFFC93C),
      TetrominoType.z: const Color(0xFFFF9F66),
    },
    isUnlocked: false,
    coinPrice: 300,
  );

  static GameTheme oceanDepths = GameTheme(
    id: 'ocean_depths',
    name: 'Ocean Depths',
    backgroundColor: const Color(0xFF001122),
    blockColors: {
      TetrominoType.i: const Color(0xFF00D4FF),
      TetrominoType.o: const Color(0xFF0099CC),
      TetrominoType.t: const Color(0xFF0066AA),
      TetrominoType.j: const Color(0xFF00AAFF),
      TetrominoType.l: const Color(0xFF00D4FF),
      TetrominoType.s: const Color(0xFF0099CC),
      TetrominoType.z: const Color(0xFF0066AA),
    },
    isUnlocked: false,
    coinPrice: 400,
  );

  static List<GameTheme> getAllThemes() {
    return [cyberNeon, retroClassic, matrixGrid, sunsetTech, oceanDepths];
  }

  static GameTheme? getThemeById(String id) {
    return getAllThemes().firstWhere(
      (theme) => theme.id == id,
      orElse: () => cyberNeon,
    );
  }
}
