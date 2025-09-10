import 'package:hive/hive.dart';

part 'expense.g.dart';

@HiveType(typeId: 1)
class Expense {
  @HiveField(0)
  String id;

  @HiveField(1)
  String title;

  @HiveField(2)
  double amount;

  @HiveField(3)
  String paidBy; // memberId

  @HiveField(4)
  List<String> splitBetween; // memberIds

  @HiveField(5)
  String category; // Food, Travel, Stay, Misc

  Expense({
    required this.id,
    required this.title,
    required this.amount,
    required this.paidBy,
    required this.splitBetween,
    required this.category,
  });
}
