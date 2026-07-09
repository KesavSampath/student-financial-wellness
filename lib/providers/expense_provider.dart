import 'dart:convert';

import 'package:flutter/material.dart';
import 'package:shared_preferences/shared_preferences.dart';

import '../features/expenses/models/expense.dart';

class ExpenseProvider extends ChangeNotifier {
  static const String _storageKey = 'expenses';

  final List<Expense> _expenses = [];

  List<Expense> get expenses => List.unmodifiable(_expenses);

  Future<void> loadExpenses() async {
    final prefs = await SharedPreferences.getInstance();

    final List<String> expenseList =
        prefs.getStringList(_storageKey) ?? [];

    _expenses.clear();

    for (final item in expenseList) {
      final Map<String, dynamic> map = jsonDecode(item);
      _expenses.add(Expense.fromMap(map));
    }

    notifyListeners();
  }

  Future<void> _saveExpenses() async {
    final prefs = await SharedPreferences.getInstance();

    final List<String> expenseList =
        _expenses.map((e) => jsonEncode(e.toMap())).toList();

    await prefs.setStringList(_storageKey, expenseList);
  }

  Future<void> addExpense(Expense expense) async {
    _expenses.insert(0, expense);
    await _saveExpenses();
    notifyListeners();
  }

  Future<void> updateExpense(Expense updatedExpense) async {
    final index =
        _expenses.indexWhere((e) => e.id == updatedExpense.id);

    if (index != -1) {
      _expenses[index] = updatedExpense;
      await _saveExpenses();
      notifyListeners();
    }
  }

  Future<void> removeExpense(String id) async {
    _expenses.removeWhere((e) => e.id == id);
    await _saveExpenses();
    notifyListeners();
  }

  Future<void> clearExpenses() async {
    _expenses.clear();
    await _saveExpenses();
    notifyListeners();
  }

  double get totalExpenses =>
      _expenses.fold(0.0, (sum, e) => sum + e.amount);

  int get expenseCount => _expenses.length;
}