import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../../../providers/budget_provider.dart';
import '../../../providers/expense_provider.dart';
import '../../../services/pdf_service.dart';

class ProfileScreen extends StatelessWidget {
  const ProfileScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Consumer2<BudgetProvider, ExpenseProvider>(
      builder: (context, budgetProvider, expenseProvider, child) {
        return Scaffold(
          appBar: AppBar(
            title: const Text("Profile"),
          ),
          body: SingleChildScrollView(
            padding: const EdgeInsets.all(20),
            child: Column(
              children: [
                const CircleAvatar(
                  radius: 45,
                  child: Icon(Icons.person, size: 45),
                ),

                const SizedBox(height: 12),

                const Text(
                  "Kesav",
                  style: TextStyle(
                    fontSize: 24,
                    fontWeight: FontWeight.bold,
                  ),
                ),

                const SizedBox(height: 30),

                Card(
                  child: ListTile(
                    leading: const Icon(Icons.account_balance_wallet),
                    title: const Text("Monthly Budget"),
                    trailing: Text(
                      "₹${budgetProvider.budget.toStringAsFixed(0)}",
                    ),
                  ),
                ),

                Card(
                  child: ListTile(
                    leading: const Icon(Icons.currency_rupee),
                    title: const Text("Total Expenses"),
                    trailing: Text(
                      "₹${expenseProvider.totalExpenses.toStringAsFixed(0)}",
                    ),
                  ),
                ),

                Card(
                  child: ListTile(
                    leading: const Icon(Icons.receipt_long),
                    title: const Text("Transactions"),
                    trailing: Text(
                      expenseProvider.expenseCount.toString(),
                    ),
                  ),
                ),

                const SizedBox(height: 25),

                SizedBox(
                  width: double.infinity,
                  child: ElevatedButton.icon(
                    icon: const Icon(Icons.picture_as_pdf),
                    label: const Text("Export PDF"),
                    onPressed: () async {
                      await PdfService.generateExpenseReport(
                        expenseProvider.expenses,
                      );
                    },
                  ),
                ),

                const SizedBox(height: 15),

                SizedBox(
                  width: double.infinity,
                  child: ElevatedButton.icon(
                    style: ElevatedButton.styleFrom(
                      backgroundColor: Colors.red,
                    ),
                    icon: const Icon(Icons.delete_forever),
                    label: const Text("Clear All Expenses"),
                    onPressed: () async {
                      final confirm = await showDialog<bool>(
                        context: context,
                        builder: (context) {
                          return AlertDialog(
                            title: const Text("Confirm"),
                            content: const Text(
                              "Delete all expenses?",
                            ),
                            actions: [
                              TextButton(
                                onPressed: () =>
                                    Navigator.pop(context, false),
                                child: const Text("Cancel"),
                              ),
                              ElevatedButton(
                                onPressed: () =>
                                    Navigator.pop(context, true),
                                child: const Text("Delete"),
                              ),
                            ],
                          );
                        },
                      );

                      if (confirm == true) {
                        await expenseProvider.clearExpenses();

                        if (context.mounted) {
                          ScaffoldMessenger.of(context).showSnackBar(
                            const SnackBar(
                              content: Text("All expenses deleted"),
                            ),
                          );
                        }
                      }
                    },
                  ),
                ),
              ],
            ),
          ),
        );
      },
    );
  }
}