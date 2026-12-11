import 'dart:convert';
import 'dart:io';

import '../../domain/entities/medication_catalog_item.dart';
import '../../domain/services/medication_catalog_service.dart'
    as domain;

class MedicationCatalogServiceImpl implements domain.MedicationCatalogService {
  const MedicationCatalogServiceImpl();

  static const List<MedicationCatalogItem> localCatalog = [
    MedicationCatalogItem(
      name: 'Losartana Potássica',
      strengths: ['25 mg', '50 mg', '100 mg'],
      forms: ['Comprimido'],
    ),
    MedicationCatalogItem(
      name: 'Metformina',
      strengths: ['500 mg', '850 mg', '1 g'],
      forms: ['Comprimido', 'Comprimido XR'],
    ),
    MedicationCatalogItem(
      name: 'Metformina XR',
      strengths: ['500 mg', '750 mg', '1 g'],
      forms: ['Comprimido'],
    ),
    MedicationCatalogItem(
      name: 'Sinvastatina',
      strengths: ['10 mg', '20 mg', '40 mg'],
      forms: ['Comprimido'],
    ),
    MedicationCatalogItem(
      name: 'Atorvastatina',
      strengths: ['10 mg', '20 mg', '40 mg', '80 mg'],
      forms: ['Comprimido'],
    ),
    MedicationCatalogItem(
      name: 'Omeprazol',
      strengths: ['10 mg', '20 mg', '40 mg'],
      forms: ['Cápsula'],
    ),
    MedicationCatalogItem(
      name: 'Pantoprazol',
      strengths: ['20 mg', '40 mg'],
      forms: ['Comprimido'],
    ),
    MedicationCatalogItem(
      name: 'AAS (Ácido Acetilsalicílico)',
      strengths: ['100 mg', '500 mg'],
      forms: ['Comprimido'],
    ),
    MedicationCatalogItem(
      name: 'Levotiroxina Sódica',
      strengths: ['25 mcg', '50 mcg', '75 mcg', '100 mcg', '125 mcg'],
      forms: ['Comprimido'],
    ),
    MedicationCatalogItem(
      name: 'Hidroclorotiazida',
      strengths: ['25 mg', '50 mg'],
      forms: ['Comprimido'],
    ),
    MedicationCatalogItem(
      name: 'Furosemida',
      strengths: ['40 mg', '10 mg/mL'],
      forms: ['Comprimido', 'Injetável'],
    ),
    MedicationCatalogItem(
      name: 'Atenolol',
      strengths: ['25 mg', '50 mg', '100 mg'],
      forms: ['Comprimido'],
    ),
    MedicationCatalogItem(
      name: 'Enalapril',
      strengths: ['5 mg', '10 mg', '20 mg'],
      forms: ['Comprimido'],
    ),
    MedicationCatalogItem(
      name: 'Anlodipino',
      strengths: ['5 mg', '10 mg'],
      forms: ['Comprimido'],
    ),
    MedicationCatalogItem(
      name: 'Captopril',
      strengths: ['25 mg', '50 mg'],
      forms: ['Comprimido'],
    ),
    MedicationCatalogItem(
      name: 'Carvedilol',
      strengths: ['3,125 mg', '6,25 mg', '12,5 mg', '25 mg'],
      forms: ['Comprimido'],
    ),
    MedicationCatalogItem(
      name: 'Clopidogrel',
      strengths: ['75 mg'],
      forms: ['Comprimido'],
    ),
    MedicationCatalogItem(
      name: 'Rivaroxabana',
      strengths: ['10 mg', '15 mg', '20 mg'],
      forms: ['Comprimido'],
    ),
    MedicationCatalogItem(
      name: 'Glibenclamida',
      strengths: ['5 mg'],
      forms: ['Comprimido'],
    ),
    MedicationCatalogItem(
      name: 'Gliclazida',
      strengths: ['30 mg', '60 mg'],
      forms: ['Comprimido'],
    ),
    MedicationCatalogItem(
      name: 'Insulina NPH',
      strengths: ['100 UI/mL'],
      forms: ['Injetável', 'Caneta'],
    ),
    MedicationCatalogItem(
      name: 'Insulina Regular',
      strengths: ['100 UI/mL'],
      forms: ['Injetável', 'Caneta'],
    ),
    MedicationCatalogItem(
      name: 'Dipirona',
      strengths: ['500 mg', '1 g', '500 mg/mL'],
      forms: ['Comprimido', 'Gotas', 'Solução oral'],
    ),
    MedicationCatalogItem(
      name: 'Paracetamol',
      strengths: ['500 mg', '750 mg', '200 mg/mL'],
      forms: ['Comprimido', 'Gotas', 'Solução oral'],
    ),
    MedicationCatalogItem(
      name: 'Ibuprofeno',
      strengths: ['400 mg', '600 mg', '100 mg/mL'],
      forms: ['Comprimido', 'Gotas', 'Suspensão oral'],
    ),
    MedicationCatalogItem(
      name: 'Amoxicilina',
      strengths: ['500 mg', '875 mg', '250 mg/5 mL'],
      forms: ['Cápsula', 'Comprimido', 'Suspensão oral'],
    ),
    MedicationCatalogItem(
      name: 'Azitromicina',
      strengths: ['500 mg', '200 mg/5 mL'],
      forms: ['Comprimido', 'Suspensão oral'],
    ),
    MedicationCatalogItem(
      name: 'Sertralina',
      strengths: ['25 mg', '50 mg', '100 mg'],
      forms: ['Comprimido'],
    ),
    MedicationCatalogItem(
      name: 'Escitalopram',
      strengths: ['10 mg', '15 mg', '20 mg'],
      forms: ['Comprimido', 'Gotas'],
    ),
    MedicationCatalogItem(
      name: 'Clonazepam',
      strengths: ['0,5 mg', '2 mg', '2,5 mg/mL'],
      forms: ['Comprimido', 'Gotas'],
    ),
    MedicationCatalogItem(
      name: 'Zolpidem',
      strengths: ['5 mg', '10 mg'],
      forms: ['Comprimido'],
    ),
    MedicationCatalogItem(
      name: 'Donepezila',
      strengths: ['5 mg', '10 mg'],
      forms: ['Comprimido'],
    ),
    MedicationCatalogItem(
      name: 'Memantina',
      strengths: ['10 mg', '20 mg'],
      forms: ['Comprimido'],
    ),
    MedicationCatalogItem(
      name: 'Vitamina D3 (Colecalciferol)',
      strengths: ['1.000 UI', '2.000 UI', '7.000 UI', '50.000 UI'],
      forms: ['Cápsula', 'Comprimido', 'Gotas'],
    ),
    MedicationCatalogItem(
      name: 'Carbonato de Cálcio',
      strengths: ['500 mg', '600 mg'],
      forms: ['Comprimido'],
    ),
    MedicationCatalogItem(
      name: 'Prednisona',
      strengths: ['5 mg', '20 mg'],
      forms: ['Comprimido'],
    ),
  ];

  @override
  List<MedicationCatalogItem> searchLocal(String query) {
    final normalized = query.trim().toLowerCase();
    if (normalized.isEmpty) {
      return localCatalog.take(8).toList();
    }
    return localCatalog
        .where((item) => item.name.toLowerCase().contains(normalized))
        .toList();
  }

  /// Queries NLM ClinicalTables RxTerms API when online (2s timeout),
  /// merging with local catalog results. Falls back to local results when
  /// unavailable.
  @override
  Future<List<MedicationCatalogItem>> search(String query) async {
    final localMatches = searchLocal(query);
    final trimmed = query.trim();
    if (trimmed.length < 3) {
      return localMatches;
    }

    try {
      final client = HttpClient()
        ..connectionTimeout = const Duration(seconds: 2);
      final uri = Uri.https(
        'clinicaltables.nlm.nih.gov',
        '/api/rxterms/v3/search',
        {
          'terms': trimmed,
          'ef': 'STRENGTHS_AND_FORMS',
          'maxList': '6',
        },
      );
      final request = await client.getUrl(uri);
      final response =
          await request.close().timeout(const Duration(seconds: 2));
      if (response.statusCode != 200) {
        client.close();
        return localMatches;
      }
      final body = await response.transform(utf8.decoder).join();
      client.close();

      final decoded = jsonDecode(body);
      if (decoded is! List || decoded.length < 3) {
        return localMatches;
      }
      final names = (decoded[1] as List<dynamic>?) ?? const [];
      final extra = (decoded[2] as Map<String, dynamic>?) ?? const {};
      final strengthsList =
          (extra['STRENGTHS_AND_FORMS'] as List<dynamic>?) ?? const [];

      final merged = <MedicationCatalogItem>[...localMatches];
      final seen = merged.map((e) => e.name.toLowerCase()).toSet();

      for (var i = 0; i < names.length; i++) {
        final rawName = names[i].toString().trim();
        if (rawName.isEmpty) continue;
        final cleanName = rawName.replaceAll(RegExp(r'\s*\([^)]*\)\s*$'), '');
        if (seen.contains(cleanName.toLowerCase())) continue;
        seen.add(cleanName.toLowerCase());

        final strengths = <String>[];
        if (i < strengthsList.length && strengthsList[i] is List) {
          for (final s in strengthsList[i] as List<dynamic>) {
            final text = s.toString().trim();
            if (text.isNotEmpty) {
              strengths.add(text);
            }
          }
        }
        merged.add(
          MedicationCatalogItem(
            name: cleanName,
            strengths: strengths.take(5).toList(),
            forms: const [
              'Comprimido',
              'Cápsula',
              'Gotas',
              'Solução oral',
            ],
          ),
        );
      }
      return merged;
    } on Object {
      return localMatches;
    }
  }
}
