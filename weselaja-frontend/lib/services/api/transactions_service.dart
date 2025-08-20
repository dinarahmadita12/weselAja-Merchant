import 'package:dio/dio.dart';

import '../../api_client/api/default_api.dart';
import '../../api_client/model/me_transactions_summary_get200_response.dart';
import '../../api_client/model/transactions.dart';
import '../../api_client/serializers.dart';
import '../../core/app_environment.dart';

class TransactionsService {
  final DefaultApi _api;

  TransactionsService([Dio? dio])
      : _api = DefaultApi(
          dio ??
              Dio(BaseOptions(
                baseUrl:
                    AppEnvironment.baseUrl, // GUNAKAN base URL dari mock server
              )),
          standardSerializers,
        );

  /// Ambil riwayat transaksi
  Future<List<Transactions>> fetchTransactions() async {
    final response = await _api.meTransactionsGet();
    final data = response.data;
    final transactions = data?.data?.toList() ?? [];
    
    // Urutkan berdasarkan waktu terbaru (webhookReceivedAt)
    transactions.sort((a, b) {
      final timeA = a.webhookReceivedAt ?? DateTime(1970);
      final timeB = b.webhookReceivedAt ?? DateTime(1970);
      return timeB.compareTo(timeA); // Descending order (terbaru dulu)
    });
    
    return transactions;
  }

  /// Ambil ringkasan transaksi
  Future<MeTransactionsSummaryGet200Response?> getTransactionSummary() async {
    print(
        "GET summary from: ${AppEnvironment.baseUrl}/me/transactions/summary");

    final response = await _api.meTransactionsSummaryGet();
    print("Response data: ${response.data}");

    return response.data;
  }
}