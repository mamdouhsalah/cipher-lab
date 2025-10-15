import 'package:cipherlab/feature/cipher/vigenere/logic/vigenereCipher_Logic.dart';
import 'package:cipherlab/feature/history/logic/history_storage.dart';
import 'package:flutter/material.dart';
import 'package:uuid/uuid.dart';

class VigenereProvider extends ChangeNotifier {
  final VigenereCipherLogic _cipher = VigenereCipherLogic();

  final textController = TextEditingController();
  final keyController = TextEditingController();

  String result = "";

  Future<void> processText(bool isEncrypt) async {
    final input = textController.text.trim();
    final key = keyController.text.trim();

    if (input.isEmpty) {
      throw Exception("Please enter text.");
    }
    if (key.isEmpty || !RegExp(r'^[A-Za-z]+$').hasMatch(key)) {
      throw Exception("Please enter a valid key (letters only).");
    }

    result = isEncrypt
        ? _cipher.encrypt(input, key)
        : _cipher.decrypt(input, key);

    await _saveHistory(isEncrypt ? "encrypt" : "decrypt");

    notifyListeners();
  }

  Future<void> _saveHistory(String action) async {
    final item = HistoryItem(
      id: const Uuid().v4(),
      cipher: "Vigenère",
      action: action,
      key: keyController.text.trim(),
      input: textController.text.trim(),
      output: result,
      time: DateTime.now().toIso8601String(),
    );
    await HistoryStorage.saveItem(item);
  }
}
