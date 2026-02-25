import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:kokpit_finans/data/remote/receipt_ocr_service.dart';

final receiptOcrServiceProvider = Provider<ReceiptOcrService>((ref) {
  final service = ReceiptOcrService();
  ref.onDispose(service.dispose);
  return service;
});

