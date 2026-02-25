import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:kokpit_finans/core/core.dart';
import 'package:kokpit_finans/domain/domain.dart';
import 'package:kokpit_finans/presentation/providers/expense_provider.dart';
import 'package:uuid/uuid.dart';

class AddExpenseScreen extends ConsumerStatefulWidget {
  const AddExpenseScreen({super.key});

  @override
  ConsumerState<AddExpenseScreen> createState() => _AddExpenseScreenState();
}

class _AddExpenseScreenState extends ConsumerState<AddExpenseScreen> {
  final _formKey = GlobalKey<FormState>();
  final _titleController = TextEditingController();
  final _amountController = TextEditingController();
  DateTime _selectedDate = DateTime.now();
  String _selectedCategory = AppStrings.categoryFood;
  bool _isInstallment = false;
  int _installmentCount = 2;

  static const List<String> _categories = [
    AppStrings.categoryFood,
    AppStrings.categoryTransport,
    AppStrings.categoryShopping,
    AppStrings.categoryBills,
    AppStrings.categoryOther,
  ];

  @override
  void dispose() {
    _titleController.dispose();
    _amountController.dispose();
    super.dispose();
  }

  Future<void> _pickDate() async {
    final picked = await showDatePicker(
      context: context,
      initialDate: _selectedDate,
      firstDate: DateTime(2020),
      lastDate: DateTime.now().add(const Duration(days: 365)),
    );
    if (picked != null) setState(() => _selectedDate = picked);
  }

  Future<void> _save() async {
    if (!_formKey.currentState!.validate()) return;
    final amount = double.tryParse(_amountController.text.replaceAll(',', '.'));
    if (amount == null || amount <= 0) {
      ScaffoldMessenger.of(context).showSnackBar(const SnackBar(content: Text('Geçerli bir miktar girin.')));
      return;
    }
    final expense = ExpenseEntity(
      id: const Uuid().v4(),
      title: _titleController.text.trim(),
      amount: amount,
      date: _selectedDate,
      category: _selectedCategory,
      isInstallment: _isInstallment,
      installmentCount: _isInstallment ? _installmentCount : 1,
    );
    await ref.read(expenseRepositoryProvider).add(expense);
    if (mounted) {
      ref.invalidate(expenseListProvider);
      ref.invalidate(upcomingInstallmentsProvider);
      ScaffoldMessenger.of(context).showSnackBar(const SnackBar(content: Text('Harcama kaydedildi.')));
      Navigator.of(context).pop();
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text(AppStrings.addExpense),
      ),
      body: Form(
        key: _formKey,
        child: ListView(
          padding: const EdgeInsets.all(16),
          children: [
            TextFormField(
              controller: _titleController,
              decoration: const InputDecoration(labelText: AppStrings.title),
              validator: (v) => v == null || v.trim().isEmpty ? 'Başlık girin' : null,
            ),
            const SizedBox(height: 16),
            TextFormField(
              controller: _amountController,
              decoration: const InputDecoration(labelText: AppStrings.amount, hintText: '0,00'),
              keyboardType: const TextInputType.numberWithOptions(decimal: true),
              validator: (v) {
                if (v == null || v.isEmpty) return 'Miktar girin';
                final n = double.tryParse(v.replaceAll(',', '.'));
                if (n == null || n <= 0) return 'Geçerli miktar girin';
                return null;
              },
            ),
            const SizedBox(height: 16),
            ListTile(
              title: const Text(AppStrings.date),
              subtitle: Text('${_selectedDate.day}.${_selectedDate.month}.${_selectedDate.year}'),
              trailing: const Icon(Icons.calendar_today),
              onTap: _pickDate,
            ),
            const SizedBox(height: 8),
            DropdownButtonFormField<String>(
              value: _selectedCategory,
              decoration: const InputDecoration(labelText: AppStrings.category),
              items: _categories.map((c) => DropdownMenuItem(value: c, child: Text(c))).toList(),
              onChanged: (v) => setState(() => _selectedCategory = v ?? _selectedCategory),
            ),
            const SizedBox(height: 16),
            SwitchListTile(
              title: const Text(AppStrings.isInstallment),
              value: _isInstallment,
              activeColor: AppColors.accentGreen,
              onChanged: (v) => setState(() => _isInstallment = v),
            ),
            if (_isInstallment) ...[
              const SizedBox(height: 8),
              DropdownButtonFormField<int>(
                value: _installmentCount,
                decoration: const InputDecoration(labelText: AppStrings.installmentCount),
                items: List.generate(24, (i) => i + 2).map((n) => DropdownMenuItem(value: n, child: Text('$n'))).toList(),
                onChanged: (v) => setState(() => _installmentCount = v ?? 2),
              ),
            ],
            const SizedBox(height: 32),
            FilledButton(
              onPressed: _save,
              child: const Padding(
                padding: EdgeInsets.symmetric(vertical: 12),
                child: Text(AppStrings.save),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
