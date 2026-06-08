import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'screens/main_menu.dart';
import 'utils/constants.dart';
import 'services/audio_service.dart';
import 'services/storage_service.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();

  final musicEnabled = await StorageService.getMusicEnabled();
  final sfxEnabled = await StorageService.getSfxEnabled();
  AudioService().setMusicEnabled(musicEnabled);
  AudioService().setSfxEnabled(sfxEnabled);

  runApp(const ProviderScope(child: NeonFlowApp()));
}

class NeonFlowApp extends StatelessWidget {
  const NeonFlowApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'NeonFlow: Cyber Puzzle',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        colorScheme: ColorScheme.dark(surface: backgroundColor),

        useMaterial3: true,
      ),
      home: const MainMenu(),
    );
  }
}
