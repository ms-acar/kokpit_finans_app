import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:intl/intl.dart';
import 'package:kokpit_finans/core/core.dart';
import 'package:kokpit_finans/domain/domain.dart';
import 'package:kokpit_finans/presentation/providers/expense_provider.dart';

class DashboardScreen extends ConsumerWidget {
  const DashboardScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final expensesAsync = ref.watch(expenseListProvider);
    final installmentsAsync = ref.watch(upcomingInstallmentsProvider);
    final currencyFormat = NumberFormat.currency(locale: 'tr_TR', symbol: '₺');

    return Scaffold(
      appBar: AppBar(
        title: Padding(
          padding: const EdgeInsets.symmetric(vertical: 4),
          child: Image.asset(
            'assets/logo_kokpit_finans.png',
            height: 32,
            fit: BoxFit.contain,
          ),
        ),
      ),
      body: RefreshIndicator(
        onRefresh: () async {
          ref.invalidate(expenseListProvider);
          ref.invalidate(upcomingInstallmentsProvider);
        },
        child: SingleChildScrollView(
          physics: const AlwaysScrollableScrollPhysics(),
          padding: const EdgeInsets.all(16),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              _buildSpendableLimitCard(context, expensesAsync, currencyFormat),
              const SizedBox(height: 16),
              _buildUpcomingInstallmentsCard(context, installmentsAsync, currencyFormat),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildSpendableLimitCard(
    BuildContext context,
    AsyncValue<List<ExpenseEntity>> expensesAsync,
    NumberFormat currencyFormat,
  ) {
    return Card(
      child: Padding(
        padding: const EdgeInsets.all(20),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              children: [
                Icon(Icons.radar, color: AppColors.accentGreen, size: 28),
                const SizedBox(width: 12),
                Text(
                  AppStrings.spendableLimit,
                  style: Theme.of(context).textTheme.titleMedium?.copyWith(
                        color: AppColors.textSecondary,
                        fontWeight: FontWeight.w600,
                      ),
                ),
              ],
            ),
            const SizedBox(height: 12),
            expensesAsync.when(
              data: (list) {
                const monthlyLimit = 10000.0;
                final total = list.fold<double>(0, (s, e) => s + e.amount);
                final remaining = monthlyLimit - total;
                return Text(
                  currencyFormat.format(remaining.clamp(0, double.infinity)),
                  style: Theme.of(context).textTheme.headlineMedium?.copyWith(
                        color: AppColors.accentGreen,
                        fontWeight: FontWeight.bold,
                      ),
                );
              },
              loading: () => const CircularProgressIndicator(),
              error: (_, __) => Text('—', style: Theme.of(context).textTheme.headlineMedium),
            ),
            const SizedBox(height: 4),
            Text(
              'Aylık limit: ${currencyFormat.format(10000)}',
              style: Theme.of(context).textTheme.bodySmall?.copyWith(color: AppColors.textSecondary),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildUpcomingInstallmentsCard(
    BuildContext context,
    AsyncValue<List<ExpenseEntity>> installmentsAsync,
    NumberFormat currencyFormat,
  ) {
    return Card(
      child: Padding(
        padding: const EdgeInsets.all(20),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              children: [
                Icon(Icons.calendar_month, color: AppColors.accentOrange, size: 28),
                const SizedBox(width: 12),
                Text(
                  AppStrings.upcomingInstallments,
                  style: Theme.of(context).textTheme.titleMedium?.copyWith(
                        color: AppColors.textSecondary,
                        fontWeight: FontWeight.w600,
                      ),
                ),
              ],
            ),
            const SizedBox(height: 12),
            installmentsAsync.when(
              data: (list) {
                if (list.isEmpty) {
                  return Padding(
                    padding: const EdgeInsets.symmetric(vertical: 12),
                    child: Text(
                      'Yaklaşan taksit yok',
                      style: Theme.of(context).textTheme.bodyMedium?.copyWith(color: AppColors.textSecondary),
                    ),
                  );
                }
                return Column(
                  children: list.take(5).map((e) {
                    return ListTile(
                      contentPadding: EdgeInsets.zero,
                      title: Text(e.title),
                      subtitle: Text('${e.installmentCount} taksit • ${currencyFormat.format(e.installmentAmount)}/ay'),
                      trailing: Text(
                        DateFormat('dd.MM.yyyy').format(e.date),
                        style: Theme.of(context).textTheme.bodySmall?.copyWith(color: AppColors.textSecondary),
                      ),
                    );
                  }).toList(),
                );
              },
              loading: () => const Center(child: Padding(padding: EdgeInsets.all(24), child: CircularProgressIndicator())),
              error: (e, _) => Text('Hata: $e', style: TextStyle(color: Colors.red.shade700)),
            ),
          ],
        ),
      ),
    );
  }
}
