import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:uuid/uuid.dart';
import '../models/trip.dart';
import '../models/expense.dart';
import '../providers/expense_provider.dart';

class AddEditExpenseScreen extends StatefulWidget {
  final Trip trip;
  final Expense? expense;
  const AddEditExpenseScreen({super.key, required this.trip, this.expense});

  @override
  State<AddEditExpenseScreen> createState() => _AddEditExpenseScreenState();
}

class _AddEditExpenseScreenState extends State<AddEditExpenseScreen> {
  final _formKey = GlobalKey<FormState>();
  final _titleController = TextEditingController();
  final _amountController = TextEditingController();
  String? _paidBy;
  List<String> _splitBetween = [];
  String _category = "Misc";

  final categories = ["Food", "Travel", "Stay", "Misc"];

  @override
  void initState() {
    super.initState();
    if (widget.expense != null) {
      _titleController.text = widget.expense!.title;
      _amountController.text = widget.expense!.amount.toString();
      _paidBy = widget.expense!.paidBy;
      _splitBetween = List.from(widget.expense!.splitBetween);
      _category = widget.expense!.category;
    }
  }

  void _saveExpense() {
    if (_formKey.currentState!.validate() &&
        _paidBy != null &&
        _splitBetween.isNotEmpty) {
      final expenseProvider =
          Provider.of<ExpenseProvider>(context, listen: false);

      final newExpense = Expense(
        id: widget.expense?.id ?? const Uuid().v4(),
        title: _titleController.text,
        amount: double.parse(_amountController.text),
        paidBy: _paidBy!,
        splitBetween: _splitBetween,
        category: _category,
      );

      if (widget.expense == null) {
        expenseProvider.addExpense(widget.trip.id, newExpense);
      } else {
        expenseProvider.updateExpense(widget.trip.id, newExpense);
      }

      Navigator.pop(context);
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      extendBodyBehindAppBar: true,
      appBar: AppBar(
        title: Text(widget.expense == null ? "Add Expense" : "Edit Expense",
            style: const TextStyle(fontWeight: FontWeight.bold, color: Colors.white)),
        backgroundColor: Colors.transparent,
        elevation: 0,
      ),
      body: Container(
        decoration: const BoxDecoration(
          gradient: LinearGradient(
            colors: [                 const Color.fromARGB(255, 104, 86, 42),
 Color.fromARGB(255, 150, 122, 11)],
            begin: Alignment.topLeft,
            end: Alignment.bottomRight,
          ),
        ),
        child: Center(
          child: SingleChildScrollView(
            padding: const EdgeInsets.all(20),
            child: Card(
              shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(16)),
              elevation: 6,
              child: Padding(
                padding: const EdgeInsets.all(20),
                child: Form(
                  key: _formKey,
                  child: Column(
                    children: [
                      TextFormField(
                        controller: _titleController,
                        decoration: const InputDecoration(
                          labelText: "Expense Title",
                          prefixIcon: Icon(Icons.title),
                          border: OutlineInputBorder(),
                        ),
                        validator: (v) =>
                            v == null || v.isEmpty ? "Enter title" : null,
                      ),
                      const SizedBox(height: 15),
                      TextFormField(
                        controller: _amountController,
                        keyboardType: TextInputType.number,
                        decoration: const InputDecoration(
                          labelText: "Amount",
                          prefixIcon: Icon(Icons.currency_rupee),
                          border: OutlineInputBorder(),
                        ),
                        validator: (v) =>
                            v == null || v.isEmpty ? "Enter amount" : null,
                      ),
                      const SizedBox(height: 15),
                      DropdownButtonFormField<String>(
                        value: _paidBy,
                        hint: const Text("Paid by"),
                        items: widget.trip.members
                            .map((m) => DropdownMenuItem(
                                  value: m.id,
                                  child: Text(m.name),
                                ))
                            .toList(),
                        onChanged: (v) => setState(() => _paidBy = v),
                        validator: (v) =>
                            v == null ? "Select who paid" : null,
                        decoration: const InputDecoration(
                          border: OutlineInputBorder(),
                          prefixIcon: Icon(Icons.person),
                        ),
                      ),
                      const SizedBox(height: 15),
                      const Align(
                        alignment: Alignment.centerLeft,
                        child: Text("Split between:",
                            style: TextStyle(fontWeight: FontWeight.bold)),
                      ),
                      Wrap(
                        spacing: 8,
                        children: widget.trip.members.map((m) {
                          final selected = _splitBetween.contains(m.id);
                          return FilterChip(
                            label: Text(m.name),
                            selected: selected,
                            onSelected: (val) {
                              setState(() {
                                if (val) {
                                  _splitBetween.add(m.id);
                                } else {
                                  _splitBetween.remove(m.id);
                                }
                              });
                            },
                          );
                        }).toList(),
                      ),
                      const SizedBox(height: 15),
                      const Align(
                        alignment: Alignment.centerLeft,
                        child: Text("Category:",
                            style: TextStyle(fontWeight: FontWeight.bold)),
                      ),
                      Wrap(
                        spacing: 10,
                        children: categories.map((c) {
                          final selected = _category == c;
                          return ChoiceChip(
                            label: Text(c),
                            selected: selected,
                            onSelected: (_) =>
                                setState(() => _category = c),
                          );
                        }).toList(),
                      ),
                      const SizedBox(height: 20),
                      SizedBox(
                        width: double.infinity,
                        child: ElevatedButton(
                          style: ElevatedButton.styleFrom(
                            backgroundColor: const Color.fromARGB(255, 104, 86, 42),
                            padding: const EdgeInsets.symmetric(vertical: 14),
                            shape: RoundedRectangleBorder(
                                borderRadius: BorderRadius.circular(12)),
                          ),
                          onPressed: _saveExpense,
                          child: const Text(
                            "Save Expense",
                            style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold ,color: Colors.white),
                          ),
                        ),
                      )
                    ],
                  ),
                ),
              ),
            ),
          ),
        ),
      ),
    );
  }
}
