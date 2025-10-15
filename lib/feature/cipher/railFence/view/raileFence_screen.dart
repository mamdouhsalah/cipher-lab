import 'package:cipherlab/core/widget/custom_snackbar.dart';
import 'package:cipherlab/feature/cipher/railFence/logic/raileFence_provider.dart';
import 'package:cipherlab/feature/cipher/railFence/view/railfenceHowItWorks_screen.dart';
import 'package:cipherlab/feature/history/view/history_screen.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:provider/provider.dart';

class RailFenceScreen extends StatelessWidget {
  const RailFenceScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final provider = context.watch<RailFenceProvider>();

    return Scaffold(
      appBar: AppBar(
        title: const Text("Rail Fence Cipher"),
        backgroundColor: const Color(0xFF46CBC8),
        centerTitle: true,
        actions: [
          IconButton(
            icon: const Icon(Icons.history),
            onPressed: () => Navigator.push(
              context,
              MaterialPageRoute(builder: (_) => const HistoryScreen()),
            ),
          ),
          IconButton(
            icon: const Icon(Icons.help_outline),
            onPressed: () => showDialog(
              context: context,
              builder: (_) => const RailFenceHowItWorksPage(),
            ),
          ),
        ],
      ),
      body: Padding(
        padding: EdgeInsets.all(16.w),
        child: SingleChildScrollView(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              TextField(
                controller: provider.textController,
                decoration: InputDecoration(
                  labelText: "Enter Text",
                  border: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(15.r),
                  ),
                ),
              ),
              SizedBox(height: 16.h),
              Row(
                children: [
                  Expanded(
                    child: TextField(
                      controller: provider.depthController,
                      enabled: !provider.isBreakMode,
                      keyboardType: TextInputType.number,
                      decoration: InputDecoration(
                        labelText: "Depth (2–25)",
                        border: OutlineInputBorder(
                          borderRadius: BorderRadius.circular(15.r),
                        ),
                      ),
                    ),
                  ),
                  SizedBox(width: 12.w),
                  Column(
                    children: [
                      const Text("Break Mode"),
                      Switch(
                        activeColor: Colors.amber,
                        value: provider.isBreakMode,
                        onChanged: provider.toggleBreakMode,
                      ),
                    ],
                  ),
                ],
              ),
              SizedBox(height: 20.h),
              Row(
                children: [
                  Expanded(
                    child: ElevatedButton.icon(
                      style: ElevatedButton.styleFrom(
                        backgroundColor: const Color(0xFF46CBC8),
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(20.r),
                        ),
                        padding: EdgeInsets.symmetric(vertical: 14.h),
                      ),
                      onPressed: () async {
                        try {
                          await provider.processText(true);
                          showCustomSnackBar(
                            context,
                            "Encrypted successfully!",
                          );
                        } catch (e) {
                          showCustomSnackBar(context, e.toString());
                        }
                      },
                      icon: const Icon(Icons.lock, color: Colors.white),
                      label: const Text(
                        "Encrypt",
                        style: TextStyle(color: Colors.white, fontSize: 16),
                      ),
                    ),
                  ),
                  SizedBox(width: 10.w),
                  Expanded(
                    child: ElevatedButton.icon(
                      style: ElevatedButton.styleFrom(
                        backgroundColor: Colors.amber,
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(20.r),
                        ),
                        padding: EdgeInsets.symmetric(vertical: 14.h),
                      ),
                      onPressed: () async {
                        try {
                          await provider.processText(false);
                          showCustomSnackBar(
                            context,
                            "Decrypted successfully!",
                          );
                        } catch (e) {
                          showCustomSnackBar(context, e.toString());
                        }
                      },
                      icon: const Icon(Icons.lock_open, color: Colors.white),
                      label: const Text(
                        "Decrypt",
                        style: TextStyle(color: Colors.white, fontSize: 16),
                      ),
                    ),
                  ),
                ],
              ),
              SizedBox(height: 20.h),
              Container(
                padding: EdgeInsets.all(16.w),
                decoration: BoxDecoration(
                  color: const Color(0xFFECFAFA),
                  borderRadius: BorderRadius.circular(15.r),
                ),
                child: SelectableText(
                  provider.result.isEmpty
                      ? "Result will appear here..."
                      : provider.result,
                  style: TextStyle(fontSize: 16.sp),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
