import 'package:cipherlab/core/widget/custom_snackbar.dart';
import 'package:cipherlab/feature/history/logic/history_provider.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:provider/provider.dart';

class HistoryScreen extends StatefulWidget {
  const HistoryScreen({super.key});

  @override
  State<HistoryScreen> createState() => _HistoryScreenState();
}

class _HistoryScreenState extends State<HistoryScreen> {
  @override
  void initState() {
    super.initState();
    Future.microtask(() {
      context.read<HistoryProvider>().loadHistory();
    });
  }

  @override
  Widget build(BuildContext context) {
    return Consumer<HistoryProvider>(
      builder: (context, provider, _) {
        return Scaffold(
          backgroundColor: Colors.white,
          appBar: AppBar(
            backgroundColor: const Color(0xFF46CBC8),
            scrolledUnderElevation: 0,
            centerTitle: true,
            title: const Text(
              "History",
              style: TextStyle(fontWeight: FontWeight.bold),
            ),
            actions: [
              if (provider.history.isNotEmpty)
                IconButton(
                  icon: Icon(Icons.delete_forever),
                  onPressed: () {
                    showDialog(
                      context: context,
                      builder: (context) => AlertDialog(
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(15.r),
                        ),
                        backgroundColor: Colors.white,
                        title: const Text("Clear All History?"),
                        content: const Text("This action cannot be undone."),
                        actions: [
                          TextButton(
                            onPressed: () => Navigator.pop(context),
                            child: const Text("Cancel"),
                          ),
                          TextButton(
                            onPressed: () {
                              provider.clearAll();
                              Navigator.pop(context);
                            },
                            child: const Text(
                              "Delete All",
                              style: TextStyle(color: Colors.red),
                            ),
                          ),
                        ],
                      ),
                    );
                  },
                ),
            ],
          ),
          body: provider.isLoading
              ? const Center(child: CircularProgressIndicator())
              : provider.history.isEmpty
              ? const Center(child: Text("No history yet."))
              : ListView.builder(
                  itemCount: provider.history.length,
                  itemBuilder: (context, index) {
                    final item = provider.history[index];
                    return Card(
                      color: Color(0xFFECFAFA),
                      margin: const EdgeInsets.symmetric(
                        horizontal: 12,
                        vertical: 6,
                      ),
                      child: Column(
                        children: [
                          ListTile(
                            title: Text(
                              "${item.cipher} (${item.action.toUpperCase()})",
                              style: const TextStyle(
                                fontSize: 18,
                                fontWeight: FontWeight.bold,
                                color: Color(0xFF46CBC8),
                              ),
                            ),
                            subtitle: Text(
                              "Key: ${item.key}\nInput: ${item.input}\nOutput: ${item.output}\nTime: ${item.time.split('T').join(' ')}",
                            ),
                            isThreeLine: true,
                          ),
                          Row(
                            mainAxisSize: MainAxisSize.max,
                            mainAxisAlignment: MainAxisAlignment.center,
                            children: [
                              IconButton(
                                icon: const Icon(
                                  Icons.copy,
                                  color: Colors.green,
                                ),
                                tooltip: "Copy Output",
                                onPressed: () {
                                  Clipboard.setData(
                                    ClipboardData(text: item.output),
                                  );
                                  showCustomSnackBar(
                                    context,
                                    "Output copied to clipboard",
                                  );
                                },
                              ),
                              IconButton(
                                icon: const Icon(
                                  Icons.delete,
                                  color: Colors.red,
                                ),
                                tooltip: "Delete Item",
                                onPressed: () => provider.deleteItem(item.id),
                              ),
                            ],
                          ),
                        ],
                      ),
                    );
                  },
                ),
        );
      },
    );
  }
}
