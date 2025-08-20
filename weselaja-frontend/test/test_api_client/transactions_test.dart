import 'package:test/test.dart';
import '../../lib/api_client/weselaja_api.dart';

// tests for Transactions
void main() {
  final instance = TransactionsBuilder();
  // TODO add properties to the builder and call build()

  group(Transactions, () {
    // ID transaksi
    // String transactionId
    test('to test the property `transactionId`', () async {
      // TODO
    });

    // Waktu transaksi (ISO 8601)
    // DateTime webhookReceivedAt
    test('to test the property `webhookReceivedAt`', () async {
      // TODO
    });

    // Nominal transaksi (dalam rupiah)
    // int amount
    test('to test the property `amount`', () async {
      // TODO
    });

    // nama pengirim (sementara QRIS atau sumber transfer pakai ini dulu)
    // String customerName
    test('to test the property `customerName`', () async {
      // TODO
    });

    // kode terakhir pembayaran
    // String epayApprovalCode
    test('to test the property `epayApprovalCode`', () async {
      // TODO
    });

    // Deskripsi singkat transaksi
    // String description
    test('to test the property `description`', () async {
      // TODO
    });
  });
}
