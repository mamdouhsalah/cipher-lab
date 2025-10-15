import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class RailFenceHowItWorksPage extends StatelessWidget {
  const RailFenceHowItWorksPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("How It Works"),
        backgroundColor: const Color(0xFF46CBC8),
        centerTitle: true,
      ),
      body: Padding(
        padding: EdgeInsets.all(16.w),
        child: ListView(
          children: [
            Text(
              "🔹 Rail Fence Cipher Concept",
              style: TextStyle(
                fontSize: 20.sp,
                fontWeight: FontWeight.bold,
                color: const Color(0xFF04686A),
              ),
            ),
            SizedBox(height: 10.h),
            Text(
              "The Rail Fence Cipher is a form of transposition cipher. "
              "It works by writing the text in a zigzag pattern across multiple 'rails' (or rows), "
              "based on a chosen depth value, then reading it row by row.",
              style: TextStyle(fontSize: 16.sp, height: 1.5),
            ),
            SizedBox(height: 20.h),
            Text(
              "🔹 Example (Depth = 3):",
              style: TextStyle(
                fontSize: 18.sp,
                fontWeight: FontWeight.bold,
                color: Colors.black87,
              ),
            ),
            SizedBox(height: 8.h),
            Container(
              padding: EdgeInsets.all(12.w),
              decoration: BoxDecoration(
                color: const Color(0xFFE8FDFD),
                borderRadius: BorderRadius.circular(10.r),
              ),
              child: Text(
                "Plaintext: HELLO WORLD\n"
                "Depth: 3\n\n"
                "We write in a zigzag pattern:\n"
                "H   O   R\n"
                "E L W L D\n"
                "L   O\n\n"
                "Then read line by line → Ciphertext: HOR ELWLD LO → HORLWLDLO",
                style: TextStyle(fontSize: 15.sp, height: 1.5),
              ),
            ),
            SizedBox(height: 20.h),
            Text(
              "🔹 Decryption",
              style: TextStyle(
                fontSize: 18.sp,
                fontWeight: FontWeight.bold,
                color: Colors.black87,
              ),
            ),
            SizedBox(height: 8.h),
            Text(
              "To decrypt, we reconstruct the zigzag pattern using the same depth "
              "and fill in the letters row by row to recover the original text.",
              style: TextStyle(fontSize: 16.sp, height: 1.5),
            ),
            SizedBox(height: 30.h),
            Center(
              child: Text(
                "👉 Depth controls how many lines the text zigzags through.",
                style: TextStyle(
                  fontSize: 15.sp,
                  color: Colors.grey[700],
                  fontStyle: FontStyle.italic,
                ),
                textAlign: TextAlign.center,
              ),
            ),
          ],
        ),
      ),
    );
  }
}
