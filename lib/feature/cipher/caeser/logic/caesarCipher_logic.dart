class CaesarCipherLogic {
  String encrypt(String text, int key) {
    text = text.toUpperCase();
    final k = ((key % 26) + 26) % 26;
    final buffer = StringBuffer();

    for (final code in text.runes) {
      if (code >= 65 && code <= 90) {
        buffer.writeCharCode(((code - 65 + k) % 26) + 65);
      } else {
        buffer.writeCharCode(code);
      }
    }
    return buffer.toString();
  }

  String decrypt(String text, int key) => encrypt(text, -key);
}
