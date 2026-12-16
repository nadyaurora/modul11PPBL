import 'dart:typed_data';

class UploadFile {
  final String name; // contoh: "foto.jpg"
  final Uint8List bytes; // isi file

  UploadFile({required this.name, required this.bytes});

  /// Ukuran file dalam KB / MB, contoh: "1.2 MB"
  String get sizeText {
    final kb = bytes.length / 1024;
    if (kb < 1024) return '${kb.toStringAsFixed(0)} KB';
    return '${(kb / 1024).toStringAsFixed(1)} MB';
  }
}
