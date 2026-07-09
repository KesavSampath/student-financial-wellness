import 'package:flutter/material.dart';
import 'package:intl/intl.dart';
import 'package:provider/provider.dart';

import '../../../providers/expense_provider.dart';
import '../models/expense.dart';

class ExpenseForm extends StatefulWidget {
  final Expense? expense;

  const ExpenseForm({
    super.key,
    this.expense,
  });

  @override
  State<ExpenseForm> createState() => _ExpenseFormState();
}

class _ExpenseFormState extends State<ExpenseForm> {
  final _formKey = GlobalKey<FormState>();

  final TextEditingController _titleController = TextEditingController();
  final TextEditingController _amountController = TextEditingController();
  final TextEditingController _notesController = TextEditingController();

  String _category = "Food";
  String _paymentMethod = "UPI";

  DateTime _selectedDate = DateTime.now();
  @override
  void initState() {
    super.initState();

    if (widget.expense != null) {
      _titleController.text = widget.expense!.title;
      _amountController.text = widget.expense!.amount.toString();
      _notesController.text = widget.expense!.notes;

      _category = widget.expense!.category;
      _paymentMethod = widget.expense!.paymentMethod;
      _selectedDate = widget.expense!.date;
    }
  }

  Future<void> _pickDate() async {
    final picked = await showDatePicker(
      context: context,
      initialDate: _selectedDate,
      firstDate: DateTime(2024),
      lastDate: DateTime(2035),
    );

    if (picked != null) {
      setState(() {
        _selectedDate = picked;
      });
    }
  }
  
    Future<void> _saveExpense() async {
    if (!_formKey.currentState!.validate()) {
      return;
    }

    final expense = Expense(
      id: widget.expense?.id ??
          DateTime.now().millisecondsSinceEpoch.toString(),
      title: _titleController.text.trim(),
      amount: double.parse(_amountController.text),
      category: _category,
      date: _selectedDate,
      paymentMethod: _paymentMethod,
      notes: _notesController.text.trim(),
    );

    final provider = context.read<ExpenseProvider>();

    if (widget.expense == null) {
      await provider.addExpense(expense);
    } else {
      await provider.updateExpense(expense);
    }

    if (mounted) {
      Navigator.pop(context);
    }
  }



  @override
  void dispose() {
    _titleController.dispose();
    _amountController.dispose();
    _notesController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Form(
      key: _formKey,
      child: Column(
        children: [
          TextFormField(
            controller: _titleController,
            decoration: const InputDecoration(
              labelText: "Expense Title",
              border: OutlineInputBorder(),
            ),
            validator: (value) {
              if (value == null || value.trim().isEmpty) {
                return "Please enter an expense title";
              }
              return null;
            },
          ),

          const SizedBox(height: 16),

          TextFormField(
            controller: _amountController,
            keyboardType: const TextInputType.numberWithOptions(decimal: true),
            decoration: const InputDecoration(
              prefixText: "₹ ",
              labelText: "Amount",
              border: OutlineInputBorder(),
            ),
            validator: (value) {
              if (value == null || value.trim().isEmpty) {
                return "Please enter an amount";
              }

              final amount = double.tryParse(value);

              if (amount == null || amount <= 0) {
                return "Enter a valid amount";
              }

              return null;
            },
          ),

          const SizedBox(height: 16),

          DropdownButtonFormField<String>(
            value: _category,
            decoration: const InputDecoration(
              labelText: "Category",
              border: OutlineInputBorder(),
            ),
            items: const [
              DropdownMenuItem(value: "Food", child: Text("Food")),
              DropdownMenuItem(value: "Travel", child: Text("Travel")),
              DropdownMenuItem(value: "Education", child: Text("Education")),
              DropdownMenuItem(value: "Shopping", child: Text("Shopping")),
              DropdownMenuItem(value: "Bills", child: Text("Bills")),
            ],
            onChanged: (value) {
              if (value != null) {
                setState(() => _category = value);
              }
            },
          ),

          const SizedBox(height: 16),

          DropdownButtonFormField<String>(
            value: _paymentMethod,
            decoration: const InputDecoration(
              labelText: "Payment Method",
              border: OutlineInputBorder(),
            ),
            items: const [
              DropdownMenuItem(value: "UPI", child: Text("UPI")),
              DropdownMenuItem(value: "Cash", child: Text("Cash")),
              DropdownMenuItem(value: "Debit Card", child: Text("Debit Card")),
              DropdownMenuItem(value: "Credit Card", child: Text("Credit Card")),
            ],
            onChanged: (value) {
              if (value != null) {
                setState(() => _paymentMethod = value);
              }
            },
          ),

          const SizedBox(height: 16),

          ListTile(
            contentPadding: EdgeInsets.zero,
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(8),
              side: const BorderSide(color: Colors.grey),
            ),
            title: const Text("Date"),
            subtitle: Text(
              DateFormat("dd MMM yyyy").format(_selectedDate),
            ),
            trailing: const Icon(Icons.calendar_today),
            onTap: _pickDate,
          ),

          const SizedBox(height: 16),

          TextFormField(
            controller: _notesController,
            maxLines: 4,
            decoration: const InputDecoration(
              labelText: "Notes",
              border: OutlineInputBorder(),
            ),
          ),

          const SizedBox(height: 24),

          SizedBox(
            width: double.infinity,
            height: 55,
            child: ElevatedButton(
              onPressed: _saveExpense,
              child: const Text(
                "Save Expense",
                style: TextStyle(
                  fontSize: 18,
                  fontWeight: FontWeight.bold,
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}