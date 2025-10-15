import 'package:cipherlab/feature/history/logic/history_provider.dart';
import 'package:flutter/material.dart';
import 'package:uuid/uuid.dart';
import 'package:cipherlab/feature/history/logic/history_storage.dart';

class RailFenceProvider with ChangeNotifier {
  final textController = TextEditingController();
  final depthController = TextEditingController();
  HistoryProvider? historyProvider;

  RailFenceProvider();

  void updateHistoryProvider(HistoryProvider history) {
    historyProvider = history;
  }

  bool isBreakMode = false;
  String result = "";

  String _cleanText(String text) {
    final upper = text.toUpperCase();
    final onlyLetters = upper.replaceAll(RegExp(r'[^A-Z]'), '');
    return onlyLetters;
  }

  String _encrypt(String text, int depth) {
    if (depth <= 1) return text;

    List<StringBuffer> rails = List.generate(depth, (_) => StringBuffer());
    int dir = 1;
    int row = 0;

    for (int i = 0; i < text.length; i++) {
      rails[row].write(text[i]);
      row += dir;
      if (row == depth - 1) dir = -1;
      else if (row == 0) dir = 1;
    }

    return rails.map((e) => e.toString()).join();
  }

  String _decrypt(String cipher, int depth) {
    if (depth <= 1) return cipher;

    List<List<bool>> mark =
        List.generate(depth, (_) => List.filled(cipher.length, false));
    int dir = 1, row = 0;

    for (int i = 0; i < cipher.length; i++) {
      mark[row][i] = true;
      row += dir;
      if (row == depth - 1) dir = -1;
      else if (row == 0) dir = 1;
    }

    List<List<String>> rail =
        List.generate(depth, (_) => List.filled(cipher.length, ""));
    int index = 0;

    for (int i = 0; i < depth; i++) {
      for (int j = 0; j < cipher.length; j++) {
        if (mark[i][j] && index < cipher.length) {
          rail[i][j] = cipher[index++];
        }
      }
    }

    String result = "";
    row = 0;
    dir = 1;

    for (int i = 0; i < cipher.length; i++) {
      result += rail[row][i];
      row += dir;
      if (row == depth - 1) dir = -1;
      else if (row == 0) dir = 1;
    }

    return result;
  }

  void toggleBreakMode(bool value) {
    isBreakMode = value;
    notifyListeners();
  }

  Future<void> processText(bool isEncrypt) async {
    String text = textController.text.trim();
    text = _cleanText(text); 
    final depthStr = depthController.text.trim();

    if (text.isEmpty) throw Exception("Please enter letters A–Z only.");

    if (isBreakMode) {
      String allResults = "";
      for (int depth = 2; depth <= 25; depth++) {
        final r = isEncrypt ? _encrypt(text, depth) : _decrypt(text, depth);
        allResults += "Depth $depth ➜ $r\n\n";
      }
      result = allResults;

      await _saveHistory(
        cipher: "Rail Fence Cipher",
        action: isEncrypt ? "encrypt" : "decrypt",
        key: "break",
        input: text,
        output: result,
      );
    } else {
      if (depthStr.isEmpty || int.tryParse(depthStr) == null) {
        throw Exception("Please enter a valid depth (2–25).");
      }

      final depth = int.parse(depthStr);
      if (depth < 2 || depth > 25) {
        throw Exception("Depth must be between 2 and 25.");
      }

      final r = isEncrypt ? _encrypt(text, depth) : _decrypt(text, depth);
      result = r;

      await _saveHistory(
        cipher: "Rail Fence Cipher",
        action: isEncrypt ? "encrypt" : "decrypt",
        key: depthStr,
        input: text,
        output: result,
      );
    }

    await historyProvider?.loadHistory();
    notifyListeners();
  }

  Future<void> _saveHistory({
    required String cipher,
    required String action,
    required String key,
    required String input,
    required String output,
  }) async {
    final item = HistoryItem(
      id: const Uuid().v4(),
      cipher: cipher,
      action: action,
      key: key,
      input: input,
      output: output,
      time: DateTime.now().toIso8601String(),
    );
    await HistoryStorage.saveItem(item);
  }
}
