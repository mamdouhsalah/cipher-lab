
import 'package:cipherlab/feature/history/logic/history_storage.dart';
import 'package:flutter/material.dart';

class HistoryProvider extends ChangeNotifier {
  List<HistoryItem> _history = [];
  bool isLoading = false;

  List<HistoryItem> get history => _history;

  Future<void> loadHistory() async {
    isLoading = true;
    notifyListeners();

    try {
      final list = await HistoryStorage.loadAll();
      _history = list..sort((a, b) => b.time.compareTo(a.time)); // latest first
    } catch (e) {
      _history = [];
      debugPrint("Failed to load history: $e");
    }

    isLoading = false;
    notifyListeners();
  }

  Future<void> deleteItem(String id) async {
    try {
      await HistoryStorage.deleteItem(id);
      _history.removeWhere((item) => item.id == id);
      notifyListeners();
    } catch (e) {
      debugPrint("Failed to delete history item: $e");
    }
  }

  Future<void> clearAll() async {
    try {
      await HistoryStorage.clearAll();
      _history.clear();
      notifyListeners();
    } catch (e) {
      debugPrint("Failed to clear history: $e");
    }
  }
}
