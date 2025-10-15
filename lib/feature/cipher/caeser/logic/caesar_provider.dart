import 'package:cipherlab/feature/cipher/caeser/logic/caesarCipher_logic.dart';
import 'package:cipherlab/feature/history/logic/history_storage.dart';
import 'package:flutter/material.dart';
import 'package:uuid/uuid.dart';

class CaesarProvider extends ChangeNotifier {
  final CaesarCipherLogic _cipher = CaesarCipherLogic();

  final textController = TextEditingController();
  final keyController = TextEditingController();

  bool isBreakMode = false;
  String result = "";

  void toggleBreakMode(bool value) {
    isBreakMode = value;
    notifyListeners();
  }

  Future<void> processText(bool isEncrypt) async {
    final input = textController.text.trim();
    if (input.isEmpty) {
      throw Exception("Please enter text.");
    }

    if (isBreakMode) {
      String allResults = "";
      for (int key = 0; key < 26; key++) {
        final r = isEncrypt
            ? _cipher.encrypt(input, key)
            : _cipher.decrypt(input, key);
        allResults += "Key $key ➜ $r\n";
      }
      result = allResults;
      await _saveHistory(isEncrypt ? "encrypt" : "decrypt");
    } else {
      if (keyController.text.trim().isEmpty ||
          int.tryParse(keyController.text) == null) {
        throw Exception("Please enter a valid key (0–25).");
      }

      final key = int.parse(keyController.text) % 26;
      final r = isEncrypt
          ? _cipher.encrypt(input, key)
          : _cipher.decrypt(input, key);
      result = r;
      await _saveHistory(isEncrypt ? "encrypt" : "decrypt");
    }

    notifyListeners();
  }

  Future<void> _saveHistory(String action) async {
    final item = HistoryItem(
      id: const Uuid().v4(),
      cipher: "Caesar",
      action: action,
      key: isBreakMode ? "break" : keyController.text.trim(),
      input: textController.text.trim(),
      output: result,
      time: DateTime.now().toIso8601String(),
    );
    await HistoryStorage.saveItem(item);
  }
}
