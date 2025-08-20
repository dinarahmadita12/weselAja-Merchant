import 'package:dio/dio.dart';

import '../../api_client/api/default_api.dart';
import '../../api_client/model/advertisements.dart';
import '../../api_client/serializers.dart';
import '../../core/app_environment.dart';

class AdvertisementsService {
  final DefaultApi _api;

  AdvertisementsService([Dio? dio])
      : _api = DefaultApi(
          dio ??
              Dio(BaseOptions(
                baseUrl: AppEnvironment.baseUrl,
              )),
          standardSerializers,
        );

  /// Ambil semua iklan dari endpoint /me/advertisements
  Future<List<Advertisements>> fetchAdvertisements() async {
    final response = await _api.meAdvertisementsGet();
    final data = response.data;
    return data?.data?.toList() ?? [];
  }
}
