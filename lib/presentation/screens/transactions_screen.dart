import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:intl/intl.dart';
import 'package:kokpit_finans/core/core.dart';
import 'package:kokpit_finans/domain/domain.dart';
import 'package:kokpit_finans/presentation/providers/expense_provider.dart';
import 'package:kokpit_finans/presentation/providers/receipt_ocr_provider.dart';
import 'package:kokpit_finans/presentation/screens/add_expense_screen.dart';

class TransactionsScreen extends ConsumerWidget {
  const TransactionsScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final expensesAsync = ref.watch(expenseListProvider);
    final currencyFormat = NumberFormat.currency(locale: 'tr_TR', symbol: '₺');

    return Scaffold(
      appBar: AppBar(
        title: const Text(AppStrings.navTransactions),
        actions: [
          IconButton(
            tooltip: 'Fiş Tara',
            icon: const Icon(Icons.document_scanner),
            onPressed: () async {
              await _scanReceipt(context, ref);
            },
          ),
          IconButton(
            icon: const Icon(Icons.add),
            onPressed: () async {
              await Navigator.of(context).push(
                MaterialPageRoute(builder: (_) => const AddExpenseScreen()),
              );
              ref.invalidate(expenseListProvider);
              ref.invalidate(upcomingInstallmentsProvider);
            },
          ),
        ],
      ),
      body: expensesAsync.when(
        data: (list) {
          if (list.isEmpty) {
            return Center(
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Icon(Icons.receipt_long, size: 64, color: AppColors.textSecondary.withValues(alpha: 0.5)),
                  const SizedBox(height: 16),
                  Text(
                    'Henüz harcama yok',
                    style: Theme.of(context).textTheme.titleMedium?.copyWith(color: AppColors.textSecondary),
                  ),
                  const SizedBox(height: 24),
                  FilledButton.icon(
                    onPressed: () => Navigator.of(context).push(
                      MaterialPageRoute(builder: (_) => const AddExpenseScreen()),
                    ),
                    icon: const Icon(Icons.add),
                    label: const Text(AppStrings.addExpense),
                  ),
                ],
              ),
            );
          }
          return RefreshIndicator(
            onRefresh: () async => ref.invalidate(expenseListProvider),
            child: ListView.builder(
              padding: const EdgeInsets.symmetric(vertical: 8, horizontal: 16),
              itemCount: list.length,
              itemBuilder: (context, i) {
                final e = list[i];
                return _ExpenseTile(expense: e, currencyFormat: currencyFormat);
              },
            ),
          );
        },
        loading: () => const Center(child: CircularProgressIndicator()),
        error: (err, _) => Center(
          child: Padding(
            padding: const EdgeInsets.all(24),
            child: Text('Hata: $err', style: TextStyle(color: Colors.red.shade700), textAlign: TextAlign.center),
          ),
        ),
      ),
    );
  }

  Future<void> _scanReceipt(BuildContext context, WidgetRef ref) async {
    final service = ref.read(receiptOcrServiceProvider);
    ScaffoldMessenger.of(context).showSnackBar(
      const SnackBar(content: Text('Kamera açılıyor, lütfen fişi kadraja alın...')),
    );
    try {
      final text = await service.captureAndSaveReceipt();
      ScaffoldMessenger.of(context).hideCurrentSnackBar();
      if (text == null) {
        return;
      }
      if (text.isEmpty) {
        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(content: Text('Fiş üzerinde okunabilir metin bulunamadı.')),
        );
        return;
      }

      // Okunan metni kullanıcıya hızlıca göster
      // (ileride buradan otomatik harcama oluşturma akışı tasarlanabilir).
      await showDialog<void>(
        context: context,
        builder: (context) => AlertDialog(
          title: const Text('Fiş Metni (OCR)'),
          content: SingleChildScrollView(
            child: Text(text),
          ),
          actions: [
            TextButton(
              onPressed: () => Navigator.of(context).pop(),
              child: const Text('Kapat'),
            ),
          ],
        ),
      );
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('Fiş metni Firebase\'e kaydedildi.')),
      );
    } catch (e) {
      ScaffoldMessenger.of(context).hideCurrentSnackBar();
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text('Fiş taranırken hata oluştu: $e')),
      );
    }
  }
}

class _ExpenseTile extends StatelessWidget {
  final ExpenseEntity expense;
  final NumberFormat currencyFormat;

  const _ExpenseTile({required this.expense, required this.currencyFormat});

  @override
  Widget build(BuildContext context) {
    return Card(
      margin: const EdgeInsets.only(bottom: 8),
      child: ListTile(
        leading: CircleAvatar(
          backgroundColor: AppColors.accentGreen.withValues(alpha: 0.2),
          child: Icon(Icons.payments, color: AppColors.accentGreen),
        ),
        title: Text(expense.title),
        subtitle: Text(
          '${expense.category} • ${DateFormat('dd.MM.yyyy').format(expense.date)}'
          '${expense.isInstallment ? ' • ${expense.installmentCount} taksit' : ''}',
          style: Theme.of(context).textTheme.bodySmall?.copyWith(color: AppColors.textSecondary),
        ),
        trailing: Text(
          currencyFormat.format(expense.amount),
          style: Theme.of(context).textTheme.titleMedium?.copyWith(
                color: AppColors.deepNavy,
                fontWeight: FontWeight.w600,
              ),
        ),
      ),
    );
  }
}
