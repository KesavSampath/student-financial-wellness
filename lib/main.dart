import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import 'core/theme/app_theme.dart';
import 'main_screen.dart';
import 'providers/budget_provider.dart';
import 'providers/expense_provider.dart';

Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized();

  final expenseProvider = ExpenseProvider();
  await expenseProvider.loadExpenses();

  final budgetProvider = BudgetProvider();
  await budgetProvider.loadBudget();

  runApp(
    MultiProvider(
      providers: [
        ChangeNotifierProvider.value(
          value: expenseProvider,
        ),
        ChangeNotifierProvider.value(
          value: budgetProvider,
        ),
      ],
      child: const BudgetlyApp(),
    ),
  );
}

class BudgetlyApp extends StatelessWidget {
  const BudgetlyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Budgetly',
      theme: AppTheme.lightTheme,
      home: const MainScreen(),
    );
  }
}