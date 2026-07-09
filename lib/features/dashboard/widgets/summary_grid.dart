import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../../../providers/budget_provider.dart';
import '../../../providers/expense_provider.dart';
import '../../budget/screens/budget_screen.dart';

class SummaryGrid extends StatelessWidget {
  const SummaryGrid({super.key});

  @override
  Widget build(BuildContext context) {
    return Consumer2<BudgetProvider, ExpenseProvider>(
      builder: (context, budgetProvider, expenseProvider, child) {
        final double budget = budgetProvider.budget;
        final double spent = expenseProvider.totalExpenses;
        final double remaining = budget - spent;
        final int transactions = expenseProvider.expenseCount;

        return GridView.count(
          shrinkWrap: true,
          physics: const NeverScrollableScrollPhysics(),
          crossAxisCount: 2,
          crossAxisSpacing: 12,
          mainAxisSpacing: 12,
          childAspectRatio: 1.4,
          children: [
            SummaryItem(
              title: "Budget",
              value: "₹${budget.toStringAsFixed(0)}",
              onTap: () {
                Navigator.push(
                  context,
                  MaterialPageRoute(
                    builder: (_) => const BudgetScreen(),
                  ),
                );
              },
            ),
            SummaryItem(
              title: "Spent",
              value: "₹${spent.toStringAsFixed(0)}",
            ),
            SummaryItem(
              title: "Remaining",
              value: "₹${remaining.toStringAsFixed(0)}",
            ),
            SummaryItem(
              title: "Transactions",
              value: transactions.toString(),
            ),
          ],
        );
      },
    );
  }
}

class SummaryItem extends StatelessWidget {
  final String title;
  final String value;
  final VoidCallback? onTap;

  const SummaryItem({
    super.key,
    required this.title,
    required this.value,
    this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: onTap,
      borderRadius: BorderRadius.circular(16),
      child: Card(
        elevation: 2,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(16),
        ),
        child: Padding(
          padding: const EdgeInsets.all(16),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Text(
                title,
                style: const TextStyle(
                  fontSize: 15,
                  color: Colors.grey,
                ),
              ),
              const SizedBox(height: 8),
              Text(
                value,
                style: const TextStyle(
                  fontSize: 22,
                  fontWeight: FontWeight.bold,
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}