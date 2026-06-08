import 'dart:async';
import 'dart:math';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../models/game_state.dart';
import '../models/piece.dart';
import '../models/tetromino.dart';
import '../utils/constants.dart';
import '../services/storage_service.dart';
import '../services/audio_service.dart';
import 'coins_provider.dart';

final gameControllerProvider = StateNotifierProvider<GameController, GameState>(
  (ref) {
    return GameController(ref);
  },
);

class GameController extends StateNotifier<GameState> {
  final Ref _ref;
  Timer? _gravityTimer;
  final Random _random = Random();

  GameController(this._ref) : super(GameState.initial(0)) {
    _initializeGame();
  }

  Future<void> _initializeGame() async {
    final highScore = await StorageService.getHighScore();
    state = GameState.initial(highScore);
  }

  void startGravity() {
    _gravityTimer?.cancel();
    final interval = getDropIntervalForLevel(state.level);
    _gravityTimer = Timer.periodic(Duration(milliseconds: interval), (_) {
      if (!state.isPaused && !state.isGameOver) {
        moveDown();
      }
    });
  }

  void stopGravity() {
    _gravityTimer?.cancel();
    _gravityTimer = null;
  }

  void spawnPiece() {
    final types = TetrominoType.values;
    final randomType = types[_random.nextInt(types.length)];

    final spawnCol = (gridColumns / 2 - 1).floor();
    final newPiece = Piece(type: randomType, row: 0, col: spawnCol);

    if (newPiece.checkCollision(state.board)) {
      stopGravity();
      state = state.copyWith(isGameOver: true);
      _checkAndSaveHighScore();
      return;
    }

    final nextType = types[_random.nextInt(types.length)];
    final nextPiece = Piece(type: nextType, row: 0, col: spawnCol);

    state = state.copyWith(currentPiece: newPiece, nextPiece: nextPiece);
  }

  void moveLeft() {
    if (state.isPaused || state.isGameOver || state.currentPiece == null) {
      return;
    }
    final moved = state.currentPiece!.move(-1, 0, state.board);
    if (moved != null) {
      state = state.copyWith(currentPiece: moved);
    }
  }

  void moveRight() {
    if (state.isPaused || state.isGameOver || state.currentPiece == null) {
      return;
    }
    final moved = state.currentPiece!.move(1, 0, state.board);
    if (moved != null) {
      state = state.copyWith(currentPiece: moved);
    }
  }

  void moveDown() {
    if (state.isPaused || state.isGameOver || state.currentPiece == null) {
      return;
    }
    final moved = state.currentPiece!.move(0, 1, state.board);
    if (moved != null) {
      state = state.copyWith(currentPiece: moved);
    } else {
      lockPiece();
    }
  }

  void rotate() {
    if (state.isPaused || state.isGameOver || state.currentPiece == null) {
      return;
    }
    final rotated = state.currentPiece!.rotate(state.board);
    if (rotated != null) {
      state = state.copyWith(currentPiece: rotated);

      AudioService().playRotate();
    }
  }

  void hardDrop() {
    if (state.isPaused || state.isGameOver || state.currentPiece == null) {
      return;
    }

    Piece? dropped = state.currentPiece;
    while (dropped != null) {
      final next = dropped.move(0, 1, state.board);
      if (next == null) {
        break;
      }
      dropped = next;
    }

    if (dropped != null) {
      state = state.copyWith(currentPiece: dropped);

      AudioService().playDrop();
      lockPiece();
    }
  }

  void lockPiece() {
    if (state.currentPiece == null) return;

    final piece = state.currentPiece!;
    final blocks = piece.getBlocks();
    final newBoard = state.board.map((row) => List<Color?>.from(row)).toList();

    for (final block in blocks) {
      final row = block.dy.toInt();
      final col = block.dx.toInt();
      if (row >= 0 && row < gridRows && col >= 0 && col < gridColumns) {
        newBoard[row][col] = piece.type.defaultColor;
      }
    }

    state = state.copyWith(board: newBoard, currentPiece: null);

    final clearedLines = checkLineClears(newBoard);

    if (clearedLines.isNotEmpty) {
      AudioService().playLineClear();

      final linesCount = clearedLines.length;
      final points = _calculateScore(linesCount, state.level);
      final newLinesCleared = state.linesCleared + linesCount;
      final newScore = state.score + points;

      _ref.read(coinsProvider.notifier).addCoins(linesCount * coinsPerLine);

      final updatedBoard = _removeLines(newBoard, clearedLines);

      state = state.copyWith(
        board: updatedBoard,
        score: newScore,
        linesCleared: newLinesCleared,
        clearingRows: clearedLines,
      );

      checkLevelUp(newLinesCleared);

      Future.delayed(const Duration(milliseconds: 200), () {
        if (mounted) {
          state = state.copyWith(clearClearingRows: true);
          spawnPiece();
        }
      });
    } else {
      spawnPiece();
    }
  }

  List<int> checkLineClears(List<List<Color?>> board) {
    final clearedRows = <int>[];

    for (int row = gridRows - 1; row >= 0; row--) {
      bool isFull = true;
      for (int col = 0; col < gridColumns; col++) {
        if (board[row][col] == null) {
          isFull = false;
          break;
        }
      }
      if (isFull) {
        clearedRows.add(row);
      }
    }

    return clearedRows;
  }

  List<List<Color?>> _removeLines(
    List<List<Color?>> board,
    List<int> clearedRows,
  ) {
    final newBoard = board.map((row) => List<Color?>.from(row)).toList();

    clearedRows.sort((a, b) => b.compareTo(a));

    for (final rowIndex in clearedRows) {
      newBoard.removeAt(rowIndex);

      newBoard.insert(0, List<Color?>.filled(gridColumns, null));
    }

    return newBoard;
  }

  int _calculateScore(int linesCount, int level) {
    int baseScore;
    switch (linesCount) {
      case 1:
        baseScore = scoreSingleLine;
        break;
      case 2:
        baseScore = scoreDoubleLine;
        break;
      case 3:
        baseScore = scoreTripleLine;
        break;
      case 4:
        baseScore = scoreTetris;
        break;
      default:
        baseScore = 0;
    }

    return baseScore * level;
  }

  void checkLevelUp(int totalLinesCleared) {
    final targetLines = getLinesNeededForLevel(state.level);

    int totalNeededForCurrentLevel = 0;
    for (int i = 1; i < state.level; i++) {
      totalNeededForCurrentLevel += getLinesNeededForLevel(i);
    }

    final linesForCurrentLevel = totalLinesCleared - totalNeededForCurrentLevel;

    if (linesForCurrentLevel >= targetLines) {
      final newLevel = state.level + 1;
      final newTarget = getLinesNeededForLevel(newLevel);
      final excessLines = linesForCurrentLevel - targetLines;
      final newLinesToNext = newTarget - excessLines;

      state = state.copyWith(
        level: newLevel,
        linesToNextLevel: newLinesToNext > 0 ? newLinesToNext : 0,
      );

      AudioService().playLevelUp();

      _ref.read(coinsProvider.notifier).addCoins(coinsPerLevel);

      startGravity();
    } else {
      final remaining = targetLines - linesForCurrentLevel;
      state = state.copyWith(linesToNextLevel: remaining > 0 ? remaining : 0);
    }
  }

  void pause() {
    if (state.isGameOver) return;
    stopGravity();
    AudioService().pauseMusic();
    state = state.copyWith(isPaused: true);
  }

  void resume() {
    if (state.isGameOver) return;
    AudioService().resumeMusic();
    state = state.copyWith(isPaused: false);
    startGravity();
  }

  Future<void> restart() async {
    stopGravity();
    final highScore = await StorageService.getHighScore();
    state = GameState.initial(highScore);
    spawnPiece();
    if (!state.isGameOver) {
      startGravity();
    }
  }

  Future<void> _checkAndSaveHighScore() async {
    if (state.score > state.highScore) {
      await StorageService.saveHighScore(state.score);
      state = state.copyWith(highScore: state.score);
    }
  }

  @override
  void dispose() {
    stopGravity();
    super.dispose();
  }
}
