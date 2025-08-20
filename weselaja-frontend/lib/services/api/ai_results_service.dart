import 'package:dio/dio.dart';

import '../../api_client/api/default_api.dart';
import '../../api_client/model/ai_results.dart';
import '../../api_client/serializers.dart';
import '../../api_client/model/me_ai_results_ai_result_id_patch_request.dart';
import '../../core/app_environment.dart';

class AiResultsService {
  final DefaultApi _api;

  AiResultsService([Dio? dio])
      : _api = DefaultApi(
          dio ?? Dio(BaseOptions(baseUrl: AppEnvironment.baseUrl)),
          standardSerializers,
        );

  /// Ambil semua hasil deteksi AI (termasuk anomaly dan salesDrop)
  Future<List<AiResults>> fetchAiResults() async {
    final response = await _api.meAiResultsGet();
    final data = response.data;
    return data?.data?.toList() ?? [];
  }

  /// Tandai AI Result sebagai acknowledged (Saya Mengerti)
  Future<bool> markAsAcknowledged(String aiResultId) async {
    final requestBody = MeAiResultsAiResultIdPatchRequest(
      (b) => b..acknowledged = true,
    );

    final response = await _api.meAiResultsAiResultIdPatch(
      aiResultId: aiResultId,
      meAiResultsAiResultIdPatchRequest: requestBody,
    );

    return response.data?.success == true;
  }
}
