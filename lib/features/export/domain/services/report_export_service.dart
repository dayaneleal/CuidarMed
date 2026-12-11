import 'dart:typed_data';

abstract class ReportExportService {
  Future<Uint8List> createPdf({required String content});

  Future<void> sharePdf(Uint8List bytes, String fileName);

  Future<void> shareText(String content, String fileName);
}
