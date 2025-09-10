import 'package:hive/hive.dart';
import 'member.dart';
import 'expense.dart';

part 'trip.g.dart';

@HiveType(typeId: 2)
class Trip {
  @HiveField(0)
  String id;

  @HiveField(1)
  String name;

  @HiveField(2)
  String destination;

  @HiveField(3)
  DateTime startDate;

  @HiveField(4)
  DateTime endDate;

  @HiveField(5)
  List<Member> members;

  @HiveField(6)
  List<Expense> expenses;

  Trip({
    required this.id,
    required this.name,
    required this.destination,
    required this.startDate,
    required this.endDate,
    required this.members,
    required this.expenses,
  });
}
