import 'package:uuid/uuid.dart';

enum ExpenseType { FOOD, TRAVEL, LEISURE, WORK, others }

class Expense {
  String id;
  final String title;
  final double amount;
  final DateTime date;
  final ExpenseType category;
  Expense({
    required this.title,
    required this.amount,
    required this.date,
    required this.category,
    String? id,
  }) : id = const Uuid().v4();
}
