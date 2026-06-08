import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../services/storage_service.dart';

final coinsProvider = StateNotifierProvider<CoinsNotifier, int>((ref) {
  return CoinsNotifier();
});

class CoinsNotifier extends StateNotifier<int> {
  CoinsNotifier() : super(0) {
    _loadCoins();
  }

  Future<void> _loadCoins() async {
    final coins = await StorageService.getCoins();
    state = coins;
  }

  Future<void> addCoins(int amount) async {
    state += amount;
    await StorageService.saveCoins(state);
  }

  Future<bool> spendCoins(int amount) async {
    if (state >= amount) {
      state -= amount;
      await StorageService.saveCoins(state);
      return true;
    }
    return false;
  }

  int get balance => state;
}
