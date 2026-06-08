import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../models/game_theme.dart';
import '../utils/theme_data.dart';
import '../services/storage_service.dart';

final currentThemeProvider = StateProvider<GameTheme>((ref) {
  return ThemeData.cyberNeon;
});

final unlockedThemesProvider = StateProvider<List<String>>((ref) {
  return ['cyber_neon'];
});

Future<void> initializeThemes() async {}

Future<void> selectTheme(String themeId) async {
  final theme = ThemeData.getThemeById(themeId);
  if (theme != null) {
    await StorageService.saveSelectedTheme(themeId);
  }
}

Future<void> unlockTheme(String themeId) async {
  await StorageService.unlockTheme(themeId);
}
