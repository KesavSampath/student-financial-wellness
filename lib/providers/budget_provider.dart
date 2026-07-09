import 'package:flutter/material.dart';
import 'package:shared_preferences/shared_preferences.dart';

class BudgetProvider extends ChangeNotifier {
  static const String _budgetKey = 'monthly_budget';

  double _budget = 8000;

  double get budget => _budget;

  BudgetProvider() {
    loadBudget();
  }

  Future<void> loadBudget() async {
    final prefs = await SharedPreferences.getInstance();

    _budget = prefs.getDouble(_budgetKey) ?? 8000;

    notifyListeners();
  }

  Future<void> setBudget(double amount) async {
    _budget = amount;

    final prefs = await SharedPreferences.getInstance();
    await prefs.setDouble(_budgetKey, amount);

    notifyListeners();
  }
}