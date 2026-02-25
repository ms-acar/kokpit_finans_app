import 'package:kokpit_finans/domain/domain.dart';
import 'package:kokpit_finans/data/local/database_helper.dart';
import 'package:kokpit_finans/data/local/database_config.dart';
import 'package:kokpit_finans/data/models/expense_model.dart';

/// Sqflite kullanarak ExpenseRepository implementasyonu.
class ExpenseRepositoryImpl implements ExpenseRepository {
  final DatabaseHelper _db = DatabaseHelper.instance;

  @override
  Future<List<ExpenseEntity>> getAll() async {
    final db = await _db.database;
    final list = await db.rawQuery(DatabaseConfig.selectAll);
    return list.map((m) => ExpenseModel.fromMap(m).toEntity()).toList();
  }

  @override
  Future<ExpenseEntity?> getById(String id) async {
    final db = await _db.database;
    final list = await db.rawQuery(DatabaseConfig.selectById(id), [id]);
    if (list.isEmpty) return null;
    return ExpenseModel.fromMap(list.first).toEntity();
  }

  @override
  Future<void> add(ExpenseEntity expense) async {
    final db = await _db.database;
    final model = ExpenseModel.fromEntity(expense);
    await db.rawInsert(
      DatabaseConfig.insert(model),
      [model.id, model.title, model.amount, model.date.toIso8601String(), model.category, model.isInstallment ? 1 : 0, model.installmentCount],
    );
  }

  @override
  Future<void> update(ExpenseEntity expense) async {
    final db = await _db.database;
    final model = ExpenseModel.fromEntity(expense);
    await db.rawUpdate(
      DatabaseConfig.update(model),
      [model.title, model.amount, model.date.toIso8601String(), model.category, model.isInstallment ? 1 : 0, model.installmentCount, model.id],
    );
  }

  @override
  Future<void> delete(String id) async {
    final db = await _db.database;
    await db.rawDelete(DatabaseConfig.deleteById(id), [id]);
  }

  @override
  Future<List<ExpenseEntity>> getUpcomingInstallments() async {
    final all = await getAll();
    final now = DateTime.now();
    return all.where((e) {
      if (!e.isInstallment || e.installmentCount <= 1) return false;
      // Basit mantık: bu ay veya gelecek aylara yayılan taksitler
      return e.date.isAfter(now.subtract(const Duration(days: 365)));
    }).toList();
  }
}
