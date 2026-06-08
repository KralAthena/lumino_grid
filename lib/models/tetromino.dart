import 'package:flutter/material.dart';

enum TetrominoType { i, o, t, j, l, s, z }

extension TetrominoTypeExtension on TetrominoType {
  Color get defaultColor {
    switch (this) {
      case TetrominoType.i:
        return const Color(0xFF00FFFF);
      case TetrominoType.o:
        return const Color(0xFFFFFF00);
      case TetrominoType.t:
        return const Color(0xFFFF00FF);
      case TetrominoType.j:
        return const Color(0xFF9000FF);
      case TetrominoType.l:
        return const Color(0xFFFFAA00);
      case TetrominoType.s:
        return const Color(0xFF00FF00);
      case TetrominoType.z:
        return const Color(0xFFFF0000);
    }
  }
}

class TetrominoShapes {
  static const List<List<Offset>> iShapes = [
    [Offset(0, 1), Offset(1, 1), Offset(2, 1), Offset(3, 1)],
    [Offset(1, 0), Offset(1, 1), Offset(1, 2), Offset(1, 3)],
    [Offset(0, 2), Offset(1, 2), Offset(2, 2), Offset(3, 2)],
    [Offset(2, 0), Offset(2, 1), Offset(2, 2), Offset(2, 3)],
  ];

  static const List<List<Offset>> oShapes = [
    [Offset(0, 0), Offset(1, 0), Offset(0, 1), Offset(1, 1)],
    [Offset(0, 0), Offset(1, 0), Offset(0, 1), Offset(1, 1)],
    [Offset(0, 0), Offset(1, 0), Offset(0, 1), Offset(1, 1)],
    [Offset(0, 0), Offset(1, 0), Offset(0, 1), Offset(1, 1)],
  ];

  static const List<List<Offset>> tShapes = [
    [Offset(1, 0), Offset(0, 1), Offset(1, 1), Offset(2, 1)],
    [Offset(1, 0), Offset(1, 1), Offset(2, 1), Offset(1, 2)],
    [Offset(0, 1), Offset(1, 1), Offset(2, 1), Offset(1, 2)],
    [Offset(1, 0), Offset(0, 1), Offset(1, 1), Offset(1, 2)],
  ];

  static const List<List<Offset>> jShapes = [
    [Offset(0, 0), Offset(0, 1), Offset(1, 1), Offset(2, 1)],
    [Offset(1, 0), Offset(2, 0), Offset(1, 1), Offset(1, 2)],
    [Offset(0, 1), Offset(1, 1), Offset(2, 1), Offset(2, 2)],
    [Offset(1, 0), Offset(1, 1), Offset(0, 2), Offset(1, 2)],
  ];

  static const List<List<Offset>> lShapes = [
    [Offset(2, 0), Offset(0, 1), Offset(1, 1), Offset(2, 1)],
    [Offset(1, 0), Offset(1, 1), Offset(1, 2), Offset(2, 2)],
    [Offset(0, 1), Offset(1, 1), Offset(2, 1), Offset(0, 2)],
    [Offset(0, 0), Offset(1, 0), Offset(1, 1), Offset(1, 2)],
  ];

  static const List<List<Offset>> sShapes = [
    [Offset(1, 0), Offset(2, 0), Offset(0, 1), Offset(1, 1)],
    [Offset(1, 0), Offset(1, 1), Offset(2, 1), Offset(2, 2)],
    [Offset(1, 1), Offset(2, 1), Offset(0, 2), Offset(1, 2)],
    [Offset(0, 0), Offset(0, 1), Offset(1, 1), Offset(1, 2)],
  ];

  static const List<List<Offset>> zShapes = [
    [Offset(0, 0), Offset(1, 0), Offset(1, 1), Offset(2, 1)],
    [Offset(2, 0), Offset(1, 1), Offset(2, 1), Offset(1, 2)],
    [Offset(0, 1), Offset(1, 1), Offset(1, 2), Offset(2, 2)],
    [Offset(1, 0), Offset(0, 1), Offset(1, 1), Offset(0, 2)],
  ];

  static List<List<Offset>> getShapes(TetrominoType type) {
    switch (type) {
      case TetrominoType.i:
        return iShapes;
      case TetrominoType.o:
        return oShapes;
      case TetrominoType.t:
        return tShapes;
      case TetrominoType.j:
        return jShapes;
      case TetrominoType.l:
        return lShapes;
      case TetrominoType.s:
        return sShapes;
      case TetrominoType.z:
        return zShapes;
    }
  }
}
