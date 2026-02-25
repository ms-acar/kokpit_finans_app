import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:kokpit_finans/domain/domain.dart';
import 'package:kokpit_finans/data/data.dart';

final expenseRepositoryProvider = Provider<ExpenseRepository>((ref) {
  return ExpenseRepositoryImpl();
});

final expenseListProvider = FutureProvider<List<ExpenseEntity>>((ref) async {
  final repo = ref.watch(expenseRepositoryProvider);
  return repo.getAll();
});

final upcomingInstallmentsProvider = FutureProvider<List<ExpenseEntity>>((ref) async {
  final repo = ref.watch(expenseRepositoryProvider);
  return repo.getUpcomingInstallments();
});
