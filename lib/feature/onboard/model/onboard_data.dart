import 'package:cipherlab/feature/onboard/model/onboard_model.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

List<SliderModel> getSliderData() {
  return [
    SliderModel(
      title: "Welcome to CipherLab",
      description: "Your secure space to explore and understand encryption.",
      icon: Icon(Icons.security, color: Colors.amber, size: 100.sp),
    ),
    SliderModel(
      title: "Encrypt & Decrypt",
      description: "Try classic ciphers like Caesar, Vigenère, and Rail Fence.",
      icon: Icon(
        Icons.no_encryption_gmailerrorred_outlined,
        color: Colors.amber,
        size: 100.sp,
      ),
    ),
    SliderModel(
      title: "Learn & Practice",
      description: "Understand each cipher step-by-step and test yourself.",
      icon: Icon(Icons.key_off_outlined, color: Colors.amber, size: 100.sp),
    ),
  ];
}
