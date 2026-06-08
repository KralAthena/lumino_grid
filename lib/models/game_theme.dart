import 'package:flutter/material.dart';
import 'tetromino.dart';

class GameTheme {
  final String id;
  final String name;
  final Color backgroundColor;
  final Map<TetrominoType, Color> blockColors;
  final String? musicAsset;
  final bool isUnlocked;
  final int? coinPrice;
  final bool isPremium;

  const GameTheme({
    required this.id,
    required this.name,
    required this.backgroundColor,
    required this.blockColors,
    this.musicAsset,
    this.isUnlocked = false,
    this.coinPrice,
    this.isPremium = false,
  });

  Color getBlockColor(TetrominoType type) {
    return blockColors[type] ?? type.defaultColor;
  }
}
