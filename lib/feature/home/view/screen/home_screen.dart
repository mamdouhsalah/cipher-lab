import 'package:cipherlab/feature/home/model/home_data.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    
    return Scaffold(
      backgroundColor: Colors.white,
      appBar: AppBar(
        scrolledUnderElevation: 0,
        backgroundColor: const Color(0xFF46CBC8),
        title: const Text(
          "CipherLab",
          style: TextStyle(color: Colors.white, fontWeight: FontWeight.bold),
        ),
        centerTitle: true,
      ),
      body: Padding(
        padding: EdgeInsets.all(16.w),
        child: ListView.builder(
          itemCount: cipherList.length,
          itemBuilder: (context, index) {
            final cipher = cipherList[index];
            return Card(
              color: const Color.fromARGB(255, 175, 246, 245),
              elevation: 4,
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(20.r),
              ),
              margin: EdgeInsets.only(bottom: 12.h),
              child: ListTile(
                contentPadding: EdgeInsets.all(16.w),
                leading: Icon(cipher.icon, color: Colors.amber, size: 32.sp),
                title: Text(
                  cipher.name,
                  style: TextStyle(
                    fontSize: 18.sp,
                    fontWeight: FontWeight.w600,
                    color: Colors.black87,
                  ),
                ),
                trailing: const Icon(
                  Icons.arrow_forward_ios,
                  color: Colors.amber,
                ),
                onTap: () {
                  Navigator.push(
                    context,
                    MaterialPageRoute(
                      builder: (context) => cipher.page,
                    ),
                  );
                },
              ),
            );
          },
        ),
      ),
    );
  }
}
