class VigenereCipherLogic {
  String _formatKey(String text, String key) {
    key = key.toUpperCase().replaceAll(RegExp(r'[^A-Z]'), '');
    if (key.isEmpty) throw Exception("Key must contain letters only.");

    String newKey = '';
    int keyIndex = 0;

    for (int i = 0; i < text.length; i++) {
      final ch = text[i];
      if (RegExp(r'[A-Za-z]').hasMatch(ch)) {
        newKey += key[keyIndex % key.length];
        keyIndex++;
      } else {
        newKey += ch;
      }
    }
    return newKey;
  }

  String encrypt(String text, String key) {
    text = text.toUpperCase();
    key = _formatKey(text, key);
    final buffer = StringBuffer();

    for (int i = 0; i < text.length; i++) {
      final t = text.codeUnitAt(i);
      final k = key.codeUnitAt(i);
      if (t >= 65 && t <= 90) {
        buffer.writeCharCode(((t + k - 2 * 65) % 26) + 65);
      } else {
        buffer.writeCharCode(t);
      }
    }
    return buffer.toString();
  }

  String decrypt(String text, String key) {
    text = text.toUpperCase();
    key = _formatKey(text, key);
    final buffer = StringBuffer();

    for (int i = 0; i < text.length; i++) {
      final t = text.codeUnitAt(i);
      final k = key.codeUnitAt(i);
      if (t >= 65 && t <= 90) {
        buffer.writeCharCode(((t - k + 26) % 26) + 65);
      } else {
        buffer.writeCharCode(t);
      }
    }
    return buffer.toString();
  }
}
