import 'dart:math';
import 'package:flutter/material.dart';

const int gridColumns = 10;
const int gridRows = 20;

const Color backgroundColor = Color(0xFF050510);

const Color neonCyan = Color(0xFF00FFFF);
const Color neonMagenta = Color(0xFFFF00FF);
const Color neonLime = Color(0xFF00FF00);
const Color neonYellow = Color(0xFFFFFF00);
const Color neonOrange = Color(0xFFFFAA00);
const Color neonPurple = Color(0xFF9000FF);
const Color neonRed = Color(0xFFFF0000);

const int scoreSingleLine = 100;
const int scoreDoubleLine = 300;
const int scoreTripleLine = 500;
const int scoreTetris = 800;

int getLinesNeededForLevel(int level) {
  return (level * 2) + 4;
}

const int baseDropInterval = 1000;
const double speedIncreasePerLevel = 0.05;
const int minDropInterval = 100;

int getDropIntervalForLevel(int level) {
  if (level <= 1) {
    return baseDropInterval;
  }

  double multiplier = pow(1 - speedIncreasePerLevel, level - 1).toDouble();
  double interval = baseDropInterval * multiplier;

  if (interval < minDropInterval) {
    return minDropInterval;
  }

  return interval.toInt();
}

const int coinsPerLine = 1;
const int coinsPerLevel = 10;
