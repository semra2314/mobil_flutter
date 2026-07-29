import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:csv/csv.dart';
import 'dart:io';

/// Script to import proverbs from CSV to Firestore
/// Run with: dart scripts/import_proverbs.dart proverbs_sample.csv

Future<void> main(List<String> args) async {
  if (args.isEmpty) {
    print('Usage: dart scripts/import_proverbs.dart <csv_file_path>');
    return;
  }

  final csvFile = args[0];
  final input = File(csvFile).readAsString();
  final rows = const CsvToListConverter().convert(input);

  if (rows.isEmpty) {
    print('CSV file is empty');
    return;
  }

  // Skip header row
  final dataRows = rows.skip(1);

  final firestore = FirebaseFirestore.instance;

  print('Starting import of ${dataRows.length} proverbs...');

  int successCount = 0;
  int errorCount = 0;

  for (final row in dataRows) {
    try {
      final proverb = {
        'id': row[0] as int,
        'type': row[1] as String,
        'title': row[2] as String,
        'meaning': row[3] as String,
        'example_sentence': row[4] as String,
        'theme_tags': (row[5] as String).split(' '),
        'created_at': row[6] as String,
      };

      await firestore.collection('proverbs').add(proverb);
      successCount++;
      print('✓ Imported: ${proverb['title']}');
    } catch (e) {
      errorCount++;
      print('✗ Error importing row: $e');
    }
  }

  print('\nImport completed:');
  print('Success: $successCount');
  print('Errors: $errorCount');
}