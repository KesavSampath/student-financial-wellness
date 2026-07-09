import 'package:flutter/material.dart';

import '../models/expense.dart';
import '../widgets/expense_form.dart';

class AddExpenseScreen extends StatelessWidget {
  final Expense? expense;

  const AddExpenseScreen({
    super.key,
    this.expense,
  });

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text(
          expense == null ? "Add Expense" : "Edit Expense",
        ),
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(20),
        child: ExpenseForm(
          expense: expense,
        ),
      ),
    );
  }
}