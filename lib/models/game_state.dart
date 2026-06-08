import 'package:flutter/material.dart';
import 'piece.dart';
import '../utils/constants.dart';

class GameState {
  final List<List<Color?>> board;
  final Piece? currentPiece;
  final Piece? nextPiece;
  final int score;
  final int level;
  final int linesCleared;
  final int linesToNextLevel;
  final bool isPaused;
  final bool isGameOver;
  final int highScore;
  final List<int>? clearingRows;

  const GameState({
    required this.board,
    this.currentPiece,
    this.nextPiece,
    this.score = 0,
    this.level = 1,
    this.linesCleared = 0,
    this.linesToNextLevel = 0,
    this.isPaused = false,
    this.isGameOver = false,
    this.highScore = 0,
    this.clearingRows,
  });

  factory GameState.initial(int highScore) {
    return GameState(
      board: List.generate(
        gridRows,
        (_) => List<Color?>.filled(gridColumns, null),
      ),
      score: 0,
      level: 1,
      linesCleared: 0,
      linesToNextLevel: getLinesNeededForLevel(1),
      isPaused: false,
      isGameOver: false,
      highScore: highScore,
    );
  }

  GameState copyWith({
    List<List<Color?>>? board,
    Piece? currentPiece,
    Piece? nextPiece,
    int? score,
    int? level,
    int? linesCleared,
    int? linesToNextLevel,
    bool? isPaused,
    bool? isGameOver,
    int? highScore,
    List<int>? clearingRows,
    bool clearClearingRows = false,
  }) {
    return GameState(
      board: board ?? this.board,
      currentPiece: currentPiece ?? this.currentPiece,
      nextPiece: nextPiece ?? this.nextPiece,
      score: score ?? this.score,
      level: level ?? this.level,
      linesCleared: linesCleared ?? this.linesCleared,
      linesToNextLevel: linesToNextLevel ?? this.linesToNextLevel,
      isPaused: isPaused ?? this.isPaused,
      isGameOver: isGameOver ?? this.isGameOver,
      highScore: highScore ?? this.highScore,
      clearingRows: clearClearingRows
          ? null
          : (clearingRows ?? this.clearingRows),
    );
  }
}
