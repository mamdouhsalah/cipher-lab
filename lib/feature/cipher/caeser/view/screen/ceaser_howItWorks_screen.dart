import 'package:flutter/material.dart';

class HowItWorksPage extends StatelessWidget {
  const HowItWorksPage({super.key});

  final List<String> steps = const [
    " Caesar Cipher shifts each letter by a fixed key value.",
    " Encryption: add the key; Decryption: subtract the key.",
    " Letters wrap around from Z → A.",
    " Non-letter characters remain unchanged.",
    " Keys > 26 are reduced by modulo 26.",
    " Break Mode: tries all keys (0–25) to find readable text.",
    " Example: A→D when key=3, Z→C after wrapping.",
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
