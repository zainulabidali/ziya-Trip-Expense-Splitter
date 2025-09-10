import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../models/trip.dart';
import '../models/expense.dart';
import '../providers/expense_provider.dart';
import 'add_edit_expense_screen.dart';

class ExpensesTab extends StatelessWidget {
  final Trip trip;
  const ExpensesTab({super.key, required this.trip});

  @override
  Widget build(BuildContext context) {
    final expenseProvider = Provider.of<ExpenseProvider>(context);

    final expenses = expenseProvider.getExpenses(trip.id);

    return Scaffold(
      body: expenses.isEmpty
          ? const Center(child: Text("No expenses yet"))
          : ListView.builder(
              itemCount: expenses.length,
              itemBuilder: (ctx, i) {
                final e = expenses[i];
                return Card(
                  child: ListTile(
                    title: Text(e.title),
                    subtitle: Text("₹${e.amount.toStringAsFixed(2)} • Paid by ${e.paidBy}"),
                    trailing: IconButton(
                      icon: const Icon(Icons.delete, color: Colors.red),
                      onPressed: () {
                        expenseProvider.deleteExpense(trip.id, e.id);
                      },
                    ),
                    onTap: () {
                      Navigator.push(
                        context,
                        MaterialPageRoute(
                          builder: (_) => AddEditExpenseScreen(trip: trip, expense: e),
                        ),
                      );
                    },
                  ),
                );
              },
            ),
      floatingActionButton: FloatingActionButton(
                backgroundColor: const Color.fromARGB(255, 104, 86, 42),

        child: const Icon(Icons.add,color: Colors.white),
        onPressed: () {
          Navigator.push(
            context,
            MaterialPageRoute(
              builder: (_) => AddEditExpenseScreen(trip: trip),
            ),
          );
        },
      ),
    );
  }
}
