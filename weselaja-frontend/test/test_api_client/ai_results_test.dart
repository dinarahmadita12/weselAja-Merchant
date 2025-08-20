import 'package:test/test.dart';
import '../../lib/api_client/weselaja_api.dart';

// tests for AiResults
void main() {
  final instance = AiResultsBuilder();
  // TODO add properties to the builder and call build()

  group(AiResults, () {
    // ID dari AI Result
    // String aiResultId
    test('to test the property `aiResultId`', () async {
      // TODO
    });

    // ID dari merchant
    // String merchantId
    test('to test the property `merchantId`', () async {
      // TODO
    });

    // Waktu deteksi anomali
    // DateTime time
    test('to test the property `time`', () async {
      // TODO
    });

    // Tingkat keyakinan AI (0-1)
    // double confidenceScore
    test('to test the property `confidenceScore`', () async {
      // TODO
    });

    // Status acknowledged notifikasi anomali
    // bool acknowledged
    test('to test the property `acknowledged`', () async {
      // TODO
    });

    // Jenis hasil AI (deteksi anomali atau penurunan penjualan)
    // String anomalyType
    test('to test the property `anomalyType`', () async {
      // TODO
    });

    // Penjelasan anomali
    // String description
    test('to test the property `description`', () async {
      // TODO
    });
  });
}
