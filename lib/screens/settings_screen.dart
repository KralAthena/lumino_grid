import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../providers/audio_provider.dart';
import '../utils/constants.dart';
import '../widgets/neon_text.dart';
import '../services/storage_service.dart';
import '../services/audio_service.dart';

class SettingsScreen extends ConsumerStatefulWidget {
  const SettingsScreen({super.key});

  @override
  ConsumerState<SettingsScreen> createState() => _SettingsScreenState();
}

class _SettingsScreenState extends ConsumerState<SettingsScreen> {
  bool _musicEnabled = true;
  bool _sfxEnabled = true;
  bool _hapticsEnabled = true;

  @override
  void initState() {
    super.initState();
    _loadSettings();
  }

  Future<void> _loadSettings() async {
    final music = await StorageService.getMusicEnabled();
    final sfx = await StorageService.getSfxEnabled();
    final haptics = await StorageService.getHapticsEnabled();
    setState(() {
      _musicEnabled = music;
      _sfxEnabled = sfx;
      _hapticsEnabled = haptics;
    });

    AudioService().setMusicEnabled(music);
    AudioService().setSfxEnabled(sfx);
  }

  Future<void> _toggleMusic(bool value) async {
    setState(() => _musicEnabled = value);
    await StorageService.saveMusicEnabled(value);
    ref.read(musicEnabledProvider.notifier).state = value;

    AudioService().setMusicEnabled(value);
  }

  Future<void> _toggleSfx(bool value) async {
    setState(() => _sfxEnabled = value);
    await StorageService.saveSfxEnabled(value);
    ref.read(sfxEnabledProvider.notifier).state = value;

    AudioService().setSfxEnabled(value);
  }

  Future<void> _toggleHaptics(bool value) async {
    setState(() => _hapticsEnabled = value);
    await StorageService.saveHapticsEnabled(value);
    ref.read(hapticsEnabledProvider.notifier).state = value;
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: backgroundColor,
      appBar: AppBar(
        backgroundColor: Colors.transparent,
        leading: IconButton(
          icon: Icon(Icons.arrow_back, color: neonCyan),
          onPressed: () => Navigator.pop(context),
        ),
        title: NeonText(text: 'SETTINGS', color: neonCyan, fontSize: 14),
      ),
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.all(24.0),
          child: Column(
            children: [
              _SettingTile(
                title: 'Music',
                value: _musicEnabled,
                onChanged: _toggleMusic,
                color: neonCyan,
              ),
              const SizedBox(height: 24),
              _SettingTile(
                title: 'Sound Effects',
                value: _sfxEnabled,
                onChanged: _toggleSfx,
                color: neonMagenta,
              ),
              const SizedBox(height: 24),
              _SettingTile(
                title: 'Haptic Feedback',
                value: _hapticsEnabled,
                onChanged: _toggleHaptics,
                color: neonLime,
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class _SettingTile extends StatelessWidget {
  final String title;
  final bool value;
  final ValueChanged<bool> onChanged;
  final Color color;

  const _SettingTile({
    required this.title,
    required this.value,
    required this.onChanged,
    required this.color,
  });

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        NeonText(text: title, color: color, fontSize: 14),
        Switch(value: value, onChanged: onChanged, activeThumbColor: color),
      ],
    );
  }
}
