import 'package:kokpit_finans/domain/entities/expense_entity.dart';

/// Yerel harcama verisi için repository arayüzü (sqflite ile implement edilecek).
abstract class ExpenseRepository {
  Future<List<ExpenseEntity>> getAll();
  Future<ExpenseEntity?> getById(String id);
  Future<void> add(ExpenseEntity expense);
  Future<void> update(ExpenseEntity expense);
  Future<void> delete(String id);
  Future<List<ExpenseEntity>> getUpcomingInstallments();
}
