import 'package:cipherlab/feature/history/logic/history_provider.dart';
import 'package:cipherlab/feature/history/view/history_screen.dart';
import 'package:cipherlab/feature/home/model/home_data.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:provider/provider.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  @override
  void initState() {
    super.initState();
    Future.microtask(
      () => context.read<HistoryProvider>().loadHistory(),
    ); // load on startup
  }

  @override
  Widget build(BuildContext context) {
    final historyProvider = context.watch<HistoryProvider>();

    return Scaffold(
      backgroundColor: Colors.white,
      appBar: AppBar(
        backgroundColor: const Color(0xFF46CBC8),
        scrolledUnderElevation: 0,
        centerTitle: true,
        title: Text(
          "CipherLab",
          style: TextStyle(
            color: Colors.white,
            fontSize: 22.sp,
            fontFamily: 'Pacifico',
          ),
        ),
      ),
      body: Padding(
        padding: EdgeInsets.all(16.w),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              "Ciphers mode",
              style: TextStyle(
                fontSize: 18.sp,
                fontWeight: FontWeight.bold,
                color: const Color(0xFF46CBC8),
              ),
            ),
            SizedBox(height: 16.h),

            Expanded(
              flex: 1,
              child: ListView.builder(
                itemCount: cipherList.length,
                itemBuilder: (context, index) {
                  final cipher = cipherList[index];
                  return Card(
                    color: const Color(0xFFAFF6F5),
                    elevation: 4,
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(20.r),
                    ),
                    margin: EdgeInsets.only(bottom: 12.h),
                    child: ListTile(
                      contentPadding: EdgeInsets.all(16.w),
                      leading: Icon(
                        cipher.icon,
                        color: Colors.amber,
                        size: 32.sp,
                      ),
                      title: Text(
                        cipher.name,
                        style: TextStyle(
                          fontSize: 18.sp,
                          fontWeight: FontWeight.w600,
                        ),
                      ),
                      trailing: const Icon(
                        Icons.arrow_forward_ios,
                        color: Colors.amber,
                      ),
                      onTap: () {
                        Navigator.push(
                          context,
                          MaterialPageRoute(builder: (_) => cipher.page),
                        );
                      },
                    ),
                  );
                },
              ),
            ),

            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Text(
                  "Recent History",
                  style: TextStyle(
                    fontSize: 18.sp,
                    fontWeight: FontWeight.bold,
                    color: const Color(0xFF46CBC8),
                  ),
                ),
                if (historyProvider.history.isNotEmpty)
                  TextButton(
                    onPressed: () {
                      Navigator.push(
                        context,
                        MaterialPageRoute(
                          builder: (_) => const HistoryScreen(),
                        ),
                      );
                    },
                    child: const Text(
                      "See all →",
                      style: TextStyle(
                        color: Color(0xFF46CBC8),
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                  ),
              ],
            ),
            SizedBox(height: 10.h),

            Expanded(
              flex: 1,
              child: Builder(
                builder: (context) {
                  if (historyProvider.isLoading) {
                    return const Center(
                      child: CircularProgressIndicator(
                        color: Color(0xFF46CBC8),
                      ),
                    );
                  }

                  if (historyProvider.history.isEmpty) {
                    return Center(
                      child: Text(
                        "No history yet.",
                        style: TextStyle(fontSize: 14.sp, color: Colors.grey),
                      ),
                    );
                  }

                  final recentItems = historyProvider.history.take(3).toList();

                  return ListView.builder(
                    itemCount: recentItems.length,
                    itemBuilder: (context, index) {
                      final item = recentItems[index];
                      return Card(
                        color: const Color(0xFFECFAFA),
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(15.r),
                        ),
                        margin: EdgeInsets.only(bottom: 8.h),
                        child: ListTile(
                          leading: const Icon(
                            Icons.history,
                            color: Colors.amber,
                          ),
                          title: Text(
                            item.cipher,
                            style: const TextStyle(fontWeight: FontWeight.bold),
                          ),
                          subtitle: Text(
                            "Key: ${item.key}\n${item.action} • ${item.time}",
                            style: TextStyle(color: Colors.grey[700]),
                          ),
                          trailing: const Icon(
                            Icons.copy,
                            color: Color(0xff46CBC8),
                            size: 20,
                          ),
                          onTap: () {
                            Navigator.push(
                              context,
                              MaterialPageRoute(
                                builder: (_) => const HistoryScreen(),
                              ),
                            );
                          },
                        ),
                      );
                    },
                  );
                },
              ),
            ),
          ],
        ),
      ),
    );
  }
}
