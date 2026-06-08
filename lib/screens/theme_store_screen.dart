import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../models/game_theme.dart';
import '../utils/theme_data.dart' as game_theme;
import '../utils/constants.dart';
import '../widgets/neon_text.dart';
import '../providers/coins_provider.dart';
import '../services/storage_service.dart';

class ThemeStoreScreen extends ConsumerStatefulWidget {
  const ThemeStoreScreen({super.key});

  @override
  ConsumerState<ThemeStoreScreen> createState() => _ThemeStoreScreenState();
}

class _ThemeStoreScreenState extends ConsumerState<ThemeStoreScreen> {
  String _selectedThemeId = 'cyber_neon';
  List<String> _unlockedThemes = ['cyber_neon'];

  @override
  void initState() {
    super.initState();
    _loadThemes();
  }

  Future<void> _loadThemes() async {
    final selected = await StorageService.getSelectedTheme();
    final unlocked = await StorageService.getUnlockedThemes();
    setState(() {
      _selectedThemeId = selected;
      _unlockedThemes = unlocked;
    });
  }

  Future<void> _selectTheme(GameTheme theme) async {
    if (!_unlockedThemes.contains(theme.id)) {
      final currentCoins = ref.read(coinsProvider);
      if (theme.coinPrice != null && currentCoins >= theme.coinPrice!) {
        final success = await ref
            .read(coinsProvider.notifier)
            .spendCoins(theme.coinPrice!);
        if (success) {
          await StorageService.unlockTheme(theme.id);
          setState(() {
            _unlockedThemes.add(theme.id);
            _selectedThemeId = theme.id;
          });
          await StorageService.saveSelectedTheme(theme.id);
          if (mounted) {
            ScaffoldMessenger.of(context).showSnackBar(
              SnackBar(
                content: Text('Theme unlocked!'),
                backgroundColor: neonCyan,
              ),
            );
          }
        }
      } else {
        if (mounted) {
          ScaffoldMessenger.of(context).showSnackBar(
            SnackBar(
              content: Text('Not enough coins!'),
              backgroundColor: neonRed,
            ),
          );
        }
      }
    } else {
      setState(() {
        _selectedThemeId = theme.id;
      });
      await StorageService.saveSelectedTheme(theme.id);
    }
  }

  @override
  Widget build(BuildContext context) {
    final coins = ref.watch(coinsProvider);
    final themes = game_theme.ThemeData.getAllThemes();

    return Scaffold(
      backgroundColor: backgroundColor,
      appBar: AppBar(
        backgroundColor: Colors.transparent,
        leading: IconButton(
          icon: Icon(Icons.arrow_back, color: neonCyan),
          onPressed: () => Navigator.pop(context),
        ),
        title: NeonText(text: 'THEME STORE', color: neonCyan, fontSize: 14),
      ),
      body: SafeArea(
        child: Column(
          children: [
            Padding(
              padding: const EdgeInsets.all(16.0),
              child: NeonText(
                text: 'Coins: $coins',
                color: neonYellow,
                fontSize: 16,
              ),
            ),

            Expanded(
              child: ListView.builder(
                padding: const EdgeInsets.all(16.0),
                itemCount: themes.length,
                itemBuilder: (context, index) {
                  final theme = themes[index];
                  final isUnlocked = _unlockedThemes.contains(theme.id);
                  final isSelected = _selectedThemeId == theme.id;

                  return _ThemeCard(
                    theme: theme,
                    isUnlocked: isUnlocked,
                    isSelected: isSelected,
                    onTap: () => _selectTheme(theme),
                  );
                },
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _ThemeCard extends StatelessWidget {
  final GameTheme theme;
  final bool isUnlocked;
  final bool isSelected;
  final VoidCallback onTap;

  const _ThemeCard({
    required this.theme,
    required this.isUnlocked,
    required this.isSelected,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        margin: const EdgeInsets.only(bottom: 16),
        padding: const EdgeInsets.all(16),
        decoration: BoxDecoration(
          color: theme.backgroundColor.withValues(alpha: 0.3),
          border: Border.all(
            color: isSelected
                ? neonCyan
                : (isUnlocked ? neonLime : neonMagenta),
            width: 2,
          ),
          borderRadius: BorderRadius.circular(12),
        ),
        child: Row(
          children: [
            Container(
              width: 60,
              height: 60,
              decoration: BoxDecoration(
                color: theme.backgroundColor,
                border: Border.all(color: neonCyan, width: 1),
                borderRadius: BorderRadius.circular(8),
              ),
              child: GridView.builder(
                physics: const NeverScrollableScrollPhysics(),
                gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                  crossAxisCount: 2,
                ),
                itemCount: 4,
                itemBuilder: (context, index) {
                  final colors = theme.blockColors.values.toList();
                  return Container(color: colors[index % colors.length]);
                },
              ),
            ),
            const SizedBox(width: 16),

            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  NeonText(
                    text: theme.name,
                    color: isSelected ? neonCyan : Colors.white,
                    fontSize: 14,
                  ),
                  const SizedBox(height: 4),
                  if (isUnlocked)
                    NeonText(
                      text: isSelected ? 'SELECTED' : 'SELECT',
                      color: neonLime,
                      fontSize: 10,
                    )
                  else if (theme.coinPrice != null)
                    NeonText(
                      text: '${theme.coinPrice} coins',
                      color: neonYellow,
                      fontSize: 10,
                    )
                  else
                    NeonText(text: 'PREMIUM', color: neonMagenta, fontSize: 10),
                ],
              ),
            ),
            if (!isUnlocked && theme.coinPrice != null)
              Icon(Icons.lock, color: neonMagenta),
          ],
        ),
      ),
    );
  }
}
