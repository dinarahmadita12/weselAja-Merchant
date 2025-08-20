import 'package:dio/dio.dart';
import '../../api_client/api/default_api.dart';
import '../../api_client/model/merchant_qris.dart';
import '../../api_client/serializers.dart';
import '../../core/app_environment.dart'; // ✅ tambahkan ini

class QrisService {
  final DefaultApi _api;

  QrisService([Dio? dio])
      : _api = DefaultApi(
          dio ??
              Dio(BaseOptions(
                baseUrl: AppEnvironment.baseUrl,
              )),
          standardSerializers,
        );

  Future<MerchantQRIS?> fetchQris() async {
    print('Memanggil endpoint QRIS...');
    final response =
        await _api.meQrisGet(); // pastikan ada meQrisGet() di OpenAPI
    print('Berhasil mendapatkan data QRIS: ${response.data}');
    return response.data;
  }
}
