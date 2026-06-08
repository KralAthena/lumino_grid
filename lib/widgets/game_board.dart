import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../models/game_theme.dart';
import '../models/piece.dart';
import '../providers/game_controller.dart';
import '../providers/theme_provider.dart';
import '../utils/constants.dart';

class GameBoard extends ConsumerWidget {
  const GameBoard({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final board = ref.watch(gameControllerProvider.select((s) => s.board));
    final currentPiece = ref.watch(
      gameControllerProvider.select((s) => s.currentPiece),
    );
    final clearingRows = ref.watch(
      gameControllerProvider.select((s) => s.clearingRows ?? const <int>[]),
    );
    final theme = ref.watch(currentThemeProvider);

    final screenWidth = MediaQuery.of(context).size.width;
    final boardWidth = screenWidth * 0.8;
    final cellSize = boardWidth / gridColumns;
    final boardHeight = cellSize * gridRows;

    return RepaintBoundary(
      child: Container(
        width: boardWidth,
        height: boardHeight,
        decoration: BoxDecoration(
          color: backgroundColor,
          border: Border.all(color: neonCyan, width: 2),
          borderRadius: BorderRadius.circular(8),
        ),
        child: ClipRRect(
          borderRadius: BorderRadius.circular(6),
          child: CustomPaint(
            size: Size(boardWidth, boardHeight),
            painter: _BoardPainter(
              board: board,
              currentPiece: currentPiece,
              clearingRows: clearingRows,
              theme: theme,
              cellSize: cellSize,
            ),
          ),
        ),
      ),
    );
  }
}

class _BoardPainter extends CustomPainter {
  final List<List<Color?>> board;
  final Piece? currentPiece;
  final List<int> clearingRows;
  final GameTheme theme;
  final double cellSize;

  _BoardPainter({
    required this.board,
    required this.currentPiece,
    required this.clearingRows,
    required this.theme,
    required this.cellSize,
  });

  @override
  void paint(Canvas canvas, Size size) {
    const gap = 1.0;
    final cellInner = cellSize - gap;

    final fallingCells = <int, Color>{};
    if (currentPiece != null) {
      final pieceColor = theme.getBlockColor(currentPiece!.type);
      for (final block in currentPiece!.getBlocks()) {
        fallingCells[block.dy.toInt() * gridColumns + block.dx.toInt()] =
            pieceColor;
      }
    }

    final clearingSet = clearingRows.toSet();

    for (int row = 0; row < gridRows; row++) {
      for (int col = 0; col < gridColumns; col++) {
        final index = row * gridColumns + col;
        Color? color = fallingCells[index] ?? board[row][col];

        if (color == null) continue;

        if (clearingSet.contains(row)) {
          color = Colors.white;
        }

        _drawCell(canvas, col, row, color, cellInner, gap);
      }
    }
  }

  void _drawCell(
    Canvas canvas,
    int col,
    int row,
    Color color,
    double cellInner,
    double gap,
  ) {
    final x = col * cellSize + gap / 2;
    final y = row * cellSize + gap / 2;
    final rect = RRect.fromRectAndRadius(
      Rect.fromLTWH(x, y, cellInner, cellInner),
      const Radius.circular(2),
    );

    final glowPaint = Paint()..color = color.withValues(alpha: 0.3);
    canvas.drawRRect(
      RRect.fromRectAndRadius(
        Rect.fromLTWH(x - 1.5, y - 1.5, cellInner + 3, cellInner + 3),
        const Radius.circular(3),
      ),
      glowPaint,
    );

    canvas.drawRRect(rect, Paint()..color = color);

    final edgePaint = Paint()
      ..color = color.withValues(alpha: 0.55)
      ..style = PaintingStyle.stroke
      ..strokeWidth = 0.5;
    canvas.drawRRect(rect, edgePaint);
  }

  @override
  bool shouldRepaint(covariant _BoardPainter oldDelegate) {
    return !identical(board, oldDelegate.board) ||
        currentPiece != oldDelegate.currentPiece ||
        clearingRows != oldDelegate.clearingRows ||
        cellSize != oldDelegate.cellSize ||
        theme != oldDelegate.theme;
  }
}
