import 'package:flutter/material.dart';

import '../widgets/balance_card.dart';
import '../widgets/greeting_section.dart';

import '../widgets/recent_transactions.dart';
import '../widgets/summary_grid.dart';

class DashboardScreen extends StatelessWidget {
  const DashboardScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        child: SingleChildScrollView(
          padding: const EdgeInsets.all(20),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: const [
              GreetingSection(),

              SizedBox(height: 24),

              BalanceCard(),

              SizedBox(height: 24),

              SummaryGrid(),

              

              

              SizedBox(height: 24),

              RecentTransactions(),

              SizedBox(height: 24),
            ],
          ),
        ),
      ),
    );
  }
}