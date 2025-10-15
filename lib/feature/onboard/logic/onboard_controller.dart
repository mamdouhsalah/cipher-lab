import 'dart:async';
import 'package:cipherlab/core/widget/custom_snackbar.dart';
import 'package:cipherlab/feature/home/view/screen/home_screen.dart';
import 'package:cipherlab/feature/onboard/model/onboard_data.dart';
import 'package:cipherlab/feature/onboard/model/onboard_model.dart';
import 'package:flutter/material.dart';

class OnboardController {
  final PageController controller = PageController();
  late List<SliderModel> slides;
  int currentIndex = 0;
  Timer? autoSlideTimer;

  OnboardController() {
    slides = getSliderData();
  }

  void startAutoSlide(VoidCallback onUpdate) {
    autoSlideTimer = Timer.periodic(const Duration(seconds: 7), (timer) {
      if (currentIndex < slides.length - 1) {
        controller.nextPage(
          duration: const Duration(milliseconds: 700),
          curve: Curves.easeInOut,
        );
      } else {
        autoSlideTimer?.cancel();
      }
      onUpdate();
    });
  }

  void dispose() {
    autoSlideTimer?.cancel();
    controller.dispose();
  }

  void nextSlide(BuildContext context, VoidCallback onUpdate) {
    if (currentIndex < slides.length - 1) {
      controller.nextPage(
        duration: const Duration(milliseconds: 700),
        curve: Curves.easeInOut,
      );
    } else {
      showCustomSnackBar(context, "Welcome to CipherLab");

      Navigator.pushReplacement(
        context,
        MaterialPageRoute(builder: (context) => const HomeScreen()),
      );
    }
    onUpdate();
  }
}
