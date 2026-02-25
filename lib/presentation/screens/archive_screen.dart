import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:kokpit_finans/core/core.dart';

/// Fatura / Garanti belgeleri arşivi - placeholder.
/// İleride kamera/ML Kit ile fiş okuma ve belge saklama eklenebilir.
class ArchiveScreen extends ConsumerWidget {
  const ArchiveScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    return Scaffold(
      appBar: AppBar(
        title: const Text(AppStrings.navArchive),
      ),
      body: Center(
        child: Padding(
          padding: const EdgeInsets.all(24),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Icon(
                Icons.folder_open,
                size: 80,
                color: AppColors.accentOrange.withValues(alpha: 0.7),
              ),
              const SizedBox(height: 24),
              Text(
                'Fatura & Garanti Belgeleri',
                style: Theme.of(context).textTheme.titleLarge?.copyWith(
                      color: AppColors.textPrimary,
                      fontWeight: FontWeight.w600,
                    ),
                textAlign: TextAlign.center,
              ),
              const SizedBox(height: 12),
              Text(
                'Bu bölümde fatura ve garanti belgelerinizi saklayabileceksiniz. '
                'Google ML Kit entegrasyonu ile fiş okuma özelliği eklenecek.',
                style: Theme.of(context).textTheme.bodyMedium?.copyWith(color: AppColors.textSecondary),
                textAlign: TextAlign.center,
              ),
            ],
          ),
        ),
      ),
    );
  }
}
