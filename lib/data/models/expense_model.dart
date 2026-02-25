import 'package:kokpit_finans/domain/domain.dart';

/// Veri katmanı modeli - JSON ve sqflite ile uyumlu.
class ExpenseModel {
  final String id;
  final String title;
  final double amount;
  final DateTime date;
  final String category;
  final bool isInstallment;
  final int installmentCount;

  const ExpenseModel({
    required this.id,
    required this.title,
    required this.amount,
    required this.date,
    required this.category,
    this.isInstallment = false,
    this.installmentCount = 1,
  });

  ExpenseEntity toEntity() => ExpenseEntity(
        id: id,
        title: title,
        amount: amount,
        date: date,
        category: category,
        isInstallment: isInstallment,
        installmentCount: installmentCount,
      );

  static ExpenseModel fromEntity(ExpenseEntity e) => ExpenseModel(
        id: e.id,
        title: e.title,
        amount: e.amount,
        date: e.date,
        category: e.category,
        isInstallment: e.isInstallment,
        installmentCount: e.installmentCount,
      );

  Map<String, Object?> toMap() => {
        'id': id,
        'title': title,
        'amount': amount,
        'date': date.toIso8601String(),
        'category': category,
        'is_installment': isInstallment ? 1 : 0,
        'installment_count': installmentCount,
      };

  factory ExpenseModel.fromMap(Map<String, Object?> map) => ExpenseModel(
        id: map['id']! as String,
        title: map['title']! as String,
        amount: (map['amount']! as num).toDouble(),
        date: DateTime.parse(map['date']! as String),
        category: map['category']! as String,
        isInstallment: (map['is_installment']! as int) == 1,
        installmentCount: map['installment_count']! as int,
      );
}
