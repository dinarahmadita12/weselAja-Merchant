import 'package:dio/dio.dart';
import '../../api_client/api/default_api.dart';
import '../../api_client/model/merchant_profile.dart';
import '../../api_client/serializers.dart';
import '../../core/app_environment.dart'; // ⬅️ pastikan ini ter-import

class ProfileService {
  final DefaultApi _api;

  ProfileService([Dio? dio])
      : _api = DefaultApi(
          dio ??
              Dio(BaseOptions(
                baseUrl: AppEnvironment.baseUrl,
              )),
          standardSerializers,
        );

  Future<MerchantProfile?> getProfile() async {
    print('Memanggil endpoint profile...');
    final response = await _api.meProfileGet();
    print('Berhasil mendapatkan data: ${response.data}');
    return response.data;
  }
}
