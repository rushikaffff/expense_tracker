import 'dart:convert';

import 'package:shared_preferences/shared_preferences.dart';

import '../models/expense.dart';

class StorageService {
  static const String key = "expenses";

  static Future<void> saveExpenses(
      List<Expense> expenses) async {
    final prefs = await SharedPreferences.getInstance();

    String data = jsonEncode(
      expenses.map((e) => e.toJson()).toList(),
    );

    await prefs.setString(key, data);
  }

  static Future<List<Expense>> loadExpenses() async {
    final prefs = await SharedPreferences.getInstance();

    String? data = prefs.getString(key);

    if (data == null) {
      return [];
    }

    List decoded = jsonDecode(data);

    return decoded
        .map((e) => Expense.fromJson(e))
        .toList();
  }
}