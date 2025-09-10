import 'package:flutter/material.dart';
import '../models/expense.dart';
import '../models/trip.dart';
import 'trip_provider.dart';

class ExpenseProvider with ChangeNotifier {
  final TripProvider tripProvider;

  ExpenseProvider({required this.tripProvider});

  List<Expense> getExpenses(String tripId) {
    final trip = tripProvider.trips.firstWhere((t) => t.id == tripId);
    return trip.expenses;
  }

  Future<void> addExpense(String tripId, Expense expense) async {
    final trip = tripProvider.trips.firstWhere((t) => t.id == tripId);
    trip.expenses.add(expense);
    await tripProvider.updateTrip(trip);
    notifyListeners();
  }

  Future<void> updateExpense(String tripId, Expense expense) async {
    final trip = tripProvider.trips.firstWhere((t) => t.id == tripId);
    final index = trip.expenses.indexWhere((e) => e.id == expense.id);
    if (index != -1) {
      trip.expenses[index] = expense;
      await tripProvider.updateTrip(trip);
      notifyListeners();
    }
  }

  Future<void> deleteExpense(String tripId, String expenseId) async {
    final trip = tripProvider.trips.firstWhere((t) => t.id == tripId);
    trip.expenses.removeWhere((e) => e.id == expenseId);
    await tripProvider.updateTrip(trip);
    notifyListeners();
  }
}
