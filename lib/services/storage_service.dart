import 'package:shared_preferences/shared_preferences.dart';

class StorageService {
  static const String _keyHighScore = 'high_score';
  static const String _keyCoins = 'coins';
  static const String _keyUnlockedThemes = 'unlocked_themes';
  static const String _keySelectedTheme = 'selected_theme';
  static const String _keyMusicEnabled = 'music_enabled';
  static const String _keySfxEnabled = 'sfx_enabled';
  static const String _keyHapticsEnabled = 'haptics_enabled';

  static Future<int> getHighScore() async {
    final prefs = await SharedPreferences.getInstance();
    return prefs.getInt(_keyHighScore) ?? 0;
  }

  static Future<void> saveHighScore(int score) async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.setInt(_keyHighScore, score);
  }

  static Future<int> getCoins() async {
    final prefs = await SharedPreferences.getInstance();
    return prefs.getInt(_keyCoins) ?? 0;
  }

  static Future<void> saveCoins(int coins) async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.setInt(_keyCoins, coins);
  }

  static Future<List<String>> getUnlockedThemes() async {
    final prefs = await SharedPreferences.getInstance();
    final themesString = prefs.getString(_keyUnlockedThemes);
    if (themesString == null || themesString.isEmpty) {
      return ['cyber_neon'];
    }
    return themesString.split(',');
  }

  static Future<void> saveUnlockedThemes(List<String> themeIds) async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.setString(_keyUnlockedThemes, themeIds.join(','));
  }

  static Future<void> unlockTheme(String themeId) async {
    final unlocked = await getUnlockedThemes();
    if (!unlocked.contains(themeId)) {
      unlocked.add(themeId);
      await saveUnlockedThemes(unlocked);
    }
  }

  static Future<String> getSelectedTheme() async {
    final prefs = await SharedPreferences.getInstance();
    return prefs.getString(_keySelectedTheme) ?? 'cyber_neon';
  }

  static Future<void> saveSelectedTheme(String themeId) async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.setString(_keySelectedTheme, themeId);
  }

  static Future<bool> getMusicEnabled() async {
    final prefs = await SharedPreferences.getInstance();
    return prefs.getBool(_keyMusicEnabled) ?? true;
  }

  static Future<void> saveMusicEnabled(bool enabled) async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.setBool(_keyMusicEnabled, enabled);
  }

  static Future<bool> getSfxEnabled() async {
    final prefs = await SharedPreferences.getInstance();
    return prefs.getBool(_keySfxEnabled) ?? true;
  }

  static Future<void> saveSfxEnabled(bool enabled) async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.setBool(_keySfxEnabled, enabled);
  }

  static Future<bool> getHapticsEnabled() async {
    final prefs = await SharedPreferences.getInstance();
    return prefs.getBool(_keyHapticsEnabled) ?? true;
  }

  static Future<void> saveHapticsEnabled(bool enabled) async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.setBool(_keyHapticsEnabled, enabled);
  }
}
