import 'package:flutter/material.dart';
import 'tetromino.dart';
import '../utils/constants.dart';

class Piece {
  final TetrominoType type;
  final int rotationIndex;
  final int row;
  final int col;

  Piece({
    required this.type,
    this.rotationIndex = 0,
    required this.row,
    required this.col,
  });

  List<Offset> getBlocks() {
    final shapes = TetrominoShapes.getShapes(type);
    final currentShape = shapes[rotationIndex % shapes.length];

    return currentShape.map((offset) {
      return Offset(col + offset.dx, row + offset.dy);
    }).toList();
  }

  Piece? rotate(List<List<Color?>> board) {
    final shapes = TetrominoShapes.getShapes(type);
    final nextRotationIndex = (rotationIndex + 1) % shapes.length;

    final rotatedPiece = Piece(
      type: type,
      rotationIndex: nextRotationIndex,
      row: row,
      col: col,
    );

    if (rotatedPiece.checkCollision(board)) {
      return null;
    }

    return rotatedPiece;
  }

  Piece? move(int dx, int dy, List<List<Color?>> board) {
    final movedPiece = Piece(
      type: type,
      rotationIndex: rotationIndex,
      row: row + dy,
      col: col + dx,
    );

    if (movedPiece.checkCollision(board)) {
      return null;
    }

    return movedPiece;
  }

  bool checkCollision(List<List<Color?>> board) {
    final blocks = getBlocks();

    for (final block in blocks) {
      final blockRow = block.dy.toInt();
      final blockCol = block.dx.toInt();

      if (blockRow < 0 ||
          blockRow >= gridRows ||
          blockCol < 0 ||
          blockCol >= gridColumns) {
        return true;
      }

      if (board[blockRow][blockCol] != null) {
        return true;
      }
    }

    return false;
  }

  Piece copyWith({
    TetrominoType? type,
    int? rotationIndex,
    int? row,
    int? col,
  }) {
    return Piece(
      type: type ?? this.type,
      rotationIndex: rotationIndex ?? this.rotationIndex,
      row: row ?? this.row,
      col: col ?? this.col,
    );
  }
}
