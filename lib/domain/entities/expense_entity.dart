/// Harcama entity - domain katmanı.
class ExpenseEntity {
  final String id;
  final String title;
  final double amount;
  final DateTime date;
  final String category;
  final bool isInstallment;
  final int installmentCount;

  const ExpenseEntity({
    required this.id,
    required this.title,
    required this.amount,
    required this.date,
    required this.category,
    this.isInstallment = false,
    this.installmentCount = 1,
  });

  /// Aylık taksit tutarı (taksitli ise).
  double get installmentAmount =>
      isInstallment && installmentCount > 0 ? amount / installmentCount : amount;
}
