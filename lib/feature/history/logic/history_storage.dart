import 'dart:convert';
import 'package:shared_preferences/shared_preferences.dart';

class HistoryItem {
  final String id;
  final String cipher;
  final String action;
  final String key;
  final String input;
  final String output;
  final String time;

  HistoryItem({
    required this.id,
    required this.cipher,
    required this.action,
    required this.key,
    required this.input,
    required this.output,
    required this.time,
  });

  Map<String, dynamic> toMap() => {
        'id': id,
        'cipher': cipher,
        'action': action,
        'key': key,
        'input': input,
        'output': output,
        'time': time,
      };

  factory HistoryItem.fromMap(Map<String, dynamic> map) => HistoryItem(
        id: map['id'],
        cipher: map['cipher'],
        action: map['action'],
        key: map['key'],
        input: map['input'],
        output: map['output'],
        time: map['time'],
      );

  String toJson() => jsonEncode(toMap());
  static HistoryItem fromJson(String s) => HistoryItem.fromMap(jsonDecode(s));
}

class HistoryStorage {
  static const String _key = 'cipher_history';

  static Future<List<HistoryItem>> loadAll() async {
    final prefs = await SharedPreferences.getInstance();
    final list = prefs.getStringList(_key) ?? [];
    return list.map((s) => HistoryItem.fromJson(s)).toList();
  }

  static Future<void> saveItem(HistoryItem item) async {
    final prefs = await SharedPreferences.getInstance();
    final list = prefs.getStringList(_key) ?? [];
    list.insert(0, item.toJson());
    await prefs.setStringList(_key, list);
  }

  static Future<void> deleteItem(String id) async {
    final prefs = await SharedPreferences.getInstance();
    final list = prefs.getStringList(_key) ?? [];
    final filtered = list
        .map((s) => HistoryItem.fromJson(s))
        .where((item) => item.id != id)
        .map((item) => item.toJson())
        .toList();
    await prefs.setStringList(_key, filtered);
  }

  static Future<void> clearAll() async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.remove(_key);
  }
}
