import 'dart:io';

import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:google_mlkit_text_recognition/google_mlkit_text_recognition.dart';
import 'package:image_picker/image_picker.dart';

/// Fiş fotoğrafını kameradan alıp OCR ile okur ve Firebase'e kaydeder.
class ReceiptOcrService {
  ReceiptOcrService({
    FirebaseFirestore? firestore,
    ImagePicker? picker,
    TextRecognizer? textRecognizer,
  })  : _firestore = firestore ?? FirebaseFirestore.instance,
        _picker = picker ?? ImagePicker(),
        _textRecognizer = textRecognizer ?? TextRecognizer();

  final FirebaseFirestore _firestore;
  final ImagePicker _picker;
  final TextRecognizer _textRecognizer;

  /// Kamerayı açar, fiş fotoğrafını çeker, metni tanır ve Firestore'a kaydeder.
  ///
  /// Dönüş: Okunan ham metin (kullanıcıya göstermek için).
  Future<String?> captureAndSaveReceipt() async {
    final image = await _picker.pickImage(
      source: ImageSource.camera,
      preferredCameraDevice: CameraDevice.rear,
      imageQuality: 85,
    );
    if (image == null) return null;

    final inputImage = InputImage.fromFilePath(image.path);
    final recognisedText = await _textRecognizer.processImage(inputImage);
    final text = recognisedText.text.trim();

    if (text.isEmpty) return '';

    await _firestore.collection('receipts').add({
      'rawText': text,
      'createdAt': FieldValue.serverTimestamp(),
      'imagePath': image.path,
    });

    return text;
  }

  Future<void> dispose() async {
    await _textRecognizer.close();
  }
}

