
import 'package:pdf/widgets.dart' as pw;
import 'package:printing/printing.dart';

import '../features/expenses/models/expense.dart';

class PdfService {
  static Future<void> generateExpenseReport(
    List<Expense> expenses,
  ) async {
    final pdf = pw.Document();

    double total = 0;

    for (final expense in expenses) {
      total += expense.amount;
    }

    pdf.addPage(
      pw.MultiPage(
        build: (context) => [
          pw.Header(
            level: 0,
            child: pw.Text(
              "Budgetly Expense Report",
              style: pw.TextStyle(
                fontSize: 24,
                fontWeight: pw.FontWeight.bold,
              ),
            ),
          ),

          pw.SizedBox(height: 20),

          pw.Text("Total Expenses: ₹${total.toStringAsFixed(2)}"),
          pw.Text("Total Transactions: ${expenses.length}"),

          pw.SizedBox(height: 20),

          pw.TableHelper.fromTextArray(
            headers: [
              "Title",
              "Category",
              "Amount",
              "Payment",
            ],
            data: expenses.map((expense) {
              return [
                expense.title,
                expense.category,
                "₹${expense.amount.toStringAsFixed(2)}",
                expense.paymentMethod,
              ];
            }).toList(),
          ),
        ],
      ),
    );

    await Printing.layoutPdf(
      onLayout: (format) async => pdf.save(),
    );
  }
}