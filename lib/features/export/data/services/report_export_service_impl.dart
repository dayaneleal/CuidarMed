import 'dart:typed_data';

import 'package:pdf/pdf.dart';
import 'package:pdf/widgets.dart' as pw;
import 'package:printing/printing.dart';
import 'package:share_plus/share_plus.dart';

import '../../domain/services/report_export_service.dart';

class ReportExportServiceImpl implements ReportExportService {
  const ReportExportServiceImpl();

  @override
  Future<Uint8List> createPdf({required String content}) async {
    final document = pw.Document();
    document.addPage(
      pw.MultiPage(
        pageFormat: PdfPageFormat.a4,
        build: (_) => [
          pw.Header(
            level: 0,
            child: pw.Text('CuidarMed - Resumo para atendimento'),
          ),
          pw.Paragraph(text: content),
          pw.SizedBox(height: 24),
          pw.Text(
            'Este relatório é uma ferramenta de organização e registro. '
            'Não oferece diagnóstico, prescrição ou recomendação clínica.',
          ),
        ],
      ),
    );
    return document.save();
  }

  @override
  Future<void> sharePdf(Uint8List bytes, String fileName) {
    return Printing.sharePdf(bytes: bytes, filename: fileName);
  }

  @override
  Future<void> shareText(String content, String fileName) {
    return Share.share(content, subject: fileName);
  }
}
