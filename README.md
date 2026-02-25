# Kokpit Finans

Harcama, fiş ve taksit takip uygulaması — kokpit (havacılık göstergeleri) temalı aydınlık arayüz.

## Özellikler

- **Dashboard (Radar):** Harcanabilir limit ve yaklaşan taksitler
- **İşlemler:** Harcama ekleme ve liste (kategori, taksit seçeneği)
- **Arşiv:** Fatura / garanti belgeleri (ML Kit entegrasyonu için hazır)

## Mimari

- **Clean Architecture:** `lib/core`, `lib/domain`, `lib/data`, `lib/presentation`
- **State management:** Riverpod
- **Yerel veritabanı:** sqflite (hazır altyapı)

## Kurulum

1. Flutter SDK yüklü olmalı.
2. Proje kökünde platform klasörlerini oluşturun:
   ```bash
   flutter create . --project-name kokpit_finans
   ```
3. Bağımlılıkları yükleyin ve çalıştırın:
   ```bash
   flutter pub get
   flutter run
   ```

## Klasör Yapısı

```
lib/
├── core/           # Tema, renkler, sabitler
├── domain/         # Entity, repository arayüzleri
├── data/           # Model, sqflite, repository implementasyonu
├── presentation/   # Riverpod provider, ekranlar
└── main.dart
```

## Veri Modeli (Expense)

- `id`, `title`, `amount`, `date`, `category`
- `isInstallment`, `installmentCount` (taksit bilgisi)
