import 'package:kokpit_finans/data/models/expense_model.dart';

/// Sqflite tablo ve sorguları - tek yerden yönetim.
class DatabaseConfig {
  static const String tableExpenses = 'expenses';

  static const String createExpenses = '''
    CREATE TABLE $tableExpenses (
      id TEXT PRIMARY KEY,
      title TEXT NOT NULL,
      amount REAL NOT NULL,
      date TEXT NOT NULL,
      category TEXT NOT NULL,
      is_installment INTEGER NOT NULL DEFAULT 0,
      installment_count INTEGER NOT NULL DEFAULT 1
    )
  ''';

  static String insert(ExpenseModel model) =>
      'INSERT INTO $tableExpenses (id, title, amount, date, category, is_installment, installment_count) '
      'VALUES (?, ?, ?, ?, ?, ?, ?)';

  static const String selectAll = 'SELECT * FROM $tableExpenses ORDER BY date DESC';
  static String selectById(String id) => 'SELECT * FROM $tableExpenses WHERE id = ?';
  static String deleteById(String id) => 'DELETE FROM $tableExpenses WHERE id = ?';

  static String update(ExpenseModel model) =>
      'UPDATE $tableExpenses SET title=?, amount=?, date=?, category=?, is_installment=?, installment_count=? WHERE id=?';
}
