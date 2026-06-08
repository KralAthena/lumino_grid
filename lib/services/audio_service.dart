import 'package:flutter/foundation.dart';
import 'package:audioplayers/audioplayers.dart';

class AudioService {
  static final AudioService _instance = AudioService._internal();
  factory AudioService() => _instance;
  AudioService._internal();

  final AudioPlayer _musicPlayer = AudioPlayer();
  final AudioPlayer _sfxPlayer = AudioPlayer();

  bool _musicEnabled = true;
  bool _sfxEnabled = true;
  bool _isMusicPlaying = false;

  Future<void> initialize() async {}

  Future<void> playMusic(String assetPath) async {
    if (!_musicEnabled) return;

    try {
      await _musicPlayer.setReleaseMode(ReleaseMode.loop);
      await _musicPlayer.play(AssetSource(assetPath));
      _isMusicPlaying = true;
    } catch (e) {
      debugPrint('Music file not found: $assetPath');
    }
  }

  Future<void> stopMusic() async {
    await _musicPlayer.stop();
    _isMusicPlaying = false;
  }

  Future<void> pauseMusic() async {
    await _musicPlayer.pause();
    _isMusicPlaying = false;
  }

  Future<void> resumeMusic() async {
    if (!_musicEnabled || _isMusicPlaying) return;
    await _musicPlayer.resume();
    _isMusicPlaying = true;
  }

  Future<void> playSFX(String assetPath) async {
    if (!_sfxEnabled) return;

    try {
      await _sfxPlayer.stop();
      await _sfxPlayer.play(AssetSource(assetPath));
    } catch (e) {
      debugPrint('SFX file not found: $assetPath');
    }
  }

  Future<void> playDrop() async {
    await playSFX('assets/audio/drop.wav');
  }

  Future<void> playRotate() async {
    await playSFX('assets/audio/rotate.wav');
  }

  Future<void> playLineClear() async {
    await playSFX('assets/audio/line_clear.wav');
  }

  Future<void> playLevelUp() async {
    await playSFX('assets/audio/level_up.wav');
  }

  void setMusicEnabled(bool enabled) {
    _musicEnabled = enabled;
    if (!enabled) {
      stopMusic();
    } else if (!_isMusicPlaying) {
      resumeMusic();
    }
  }

  void setSfxEnabled(bool enabled) {
    _sfxEnabled = enabled;
  }

  Future<void> setMusicVolume(double volume) async {
    await _musicPlayer.setVolume(volume.clamp(0.0, 1.0));
  }

  Future<void> setSfxVolume(double volume) async {
    await _sfxPlayer.setVolume(volume.clamp(0.0, 1.0));
  }

  void dispose() {
    _musicPlayer.dispose();
    _sfxPlayer.dispose();
  }
}
