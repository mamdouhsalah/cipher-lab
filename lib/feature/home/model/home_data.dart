import 'package:cipherlab/feature/cipher/railFence/view/raileFence_screen.dart';
import 'package:cipherlab/feature/cipher/vigenere/view/vigenere_screen.dart';
import 'package:cipherlab/feature/cipher/caeser/view/screen/caesarCipher_screen.dart';

import 'package:cipherlab/feature/home/model/home_model.dart';
import 'package:flutter/material.dart';

final List<CipherModel> cipherList = [
  CipherModel(
    name: "Caesar Cipher",
    icon: Icons.key_outlined,
    page:  CaesarCipherPage(),
  ),
  CipherModel(
    name: "Vigenère Cipher",
    icon: Icons.lock_outline,
    page:  VigenereScreen(),
  ),
  CipherModel(
    name: "Rail Fence Cipher",
    icon: Icons.timeline,
    page:  RailFenceScreen(),
  ),
];
