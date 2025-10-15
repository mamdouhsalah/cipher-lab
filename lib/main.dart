import 'package:cipherlab/feature/cipher/railFence/logic/raileFence_provider.dart';
import 'package:cipherlab/feature/cipher/vigenere/logic/vigenere_provider.dart';
import 'package:cipherlab/feature/cipher/caeser/logic/caesar_provider.dart';
import 'package:cipherlab/feature/history/logic/history_provider.dart';
import 'package:cipherlab/myApp.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();

  runApp(
    MultiProvider(
      providers: [
        ChangeNotifierProvider(create: (_) => CaesarProvider()),
        ChangeNotifierProvider(create: (_) => VigenereProvider()),
        ChangeNotifierProvider(create: (_) => HistoryProvider()),

        ChangeNotifierProxyProvider<HistoryProvider, RailFenceProvider>(
          create: (context) => RailFenceProvider(),
          update: (context, history, provider) {
            provider ??= RailFenceProvider();
            provider.updateHistoryProvider(history);
            return provider;
          },
        ),
      ],
      child: const MyApp(),
    ),
  );
}
