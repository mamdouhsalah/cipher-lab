import 'package:flutter/material.dart';

class VigenereHowItWorksScreen extends StatelessWidget {
  const VigenereHowItWorksScreen({super.key});

  final List<String> steps = const [
    "Vigenère Cipher uses a keyword to determine shifting values.",
    "Each letter in the key defines how much to shift the corresponding plaintext letter.",
    "Encryption: shift forward by key letter's position (A=0, B=1, ...).",
    "Decryption: shift backward by key letter's position.",
    "Non-letter characters remain unchanged.",
    "Key letters repeat to match the plaintext length.",
    "Example: key = 'KEY', text = 'HELLO' → result = 'RIJVS'.",
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        scrolledUnderElevation: 0,
        centerTitle: true,
        title: const Text('How It Works'),
        backgroundColor: const Color(0xFF46CBC8),
      ),
      body: ListView.separated(
        padding: const EdgeInsets.all(12),
        itemCount: steps.length,
        separatorBuilder: (_, __) => const Divider(),
        itemBuilder: (context, i) {
          return ListTile(
            leading: CircleAvatar(
              backgroundColor: const Color(0xFF46CBC8),
              child: Text(
                '${i + 1}',
                style: const TextStyle(color: Colors.white),
              ),
            ),
            title: Text(steps[i]),
          );
        },
      ),
    );
  }
}
