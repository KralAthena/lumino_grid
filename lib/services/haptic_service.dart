import 'package:flutter/services.dart';

class HapticService {
  static final HapticService _instance = HapticService._internal();
  factory HapticService() => _instance;
  HapticService._internal();

  bool _enabled = true;

  void setEnabled(bool enabled) {
    _enabled = enabled;
  }

  void lightImpact() {
    if (!_enabled) return;
    HapticFeedback.lightImpact();
  }

  void mediumImpact() {
    if (!_enabled) return;
    HapticFeedback.mediumImpact();
  }

  void heavyImpact() {
    if (!_enabled) return;
    HapticFeedback.heavyImpact();
  }

  void selectionClick() {
    if (!_enabled) return;
    HapticFeedback.selectionClick();
  }
}
