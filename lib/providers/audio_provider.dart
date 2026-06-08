import 'package:flutter_riverpod/flutter_riverpod.dart';

final musicEnabledProvider = StateProvider<bool>((ref) {
  return true;
});

final sfxEnabledProvider = StateProvider<bool>((ref) {
  return true;
});

final hapticsEnabledProvider = StateProvider<bool>((ref) {
  return true;
});

Future<void> initializeAudioSettings() async {}
