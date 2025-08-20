//
// AUTO-GENERATED FILE, DO NOT MODIFY!
//

import 'package:dio/dio.dart';
import 'package:built_value/serializer.dart';
import 'serializers.dart';
import 'auth/bearer_auth.dart';
import 'api/default_api.dart';

class WeselajaApi {
  static const String basePath =
      r'https://aadfd5df-6427-459d-b6ef-3ad918238b4d.mock.pstmn.io';

  // static const String basePath = r'http://192.168.110.27:8080/v1';
  final Dio dio;
  final Serializers serializers;

  WeselajaApi({
    Dio? dio,
    Serializers? serializers,
    //String? basePathOverride,
    List<Interceptor>? interceptors,
  })  : this.serializers = serializers ?? standardSerializers,
        this.dio = dio ??
            Dio(BaseOptions(
              baseUrl: basePath,
              connectTimeout: const Duration(milliseconds: 5000),
              receiveTimeout: const Duration(milliseconds: 3000),
            )) {
    if (interceptors == null) {
      this.dio.interceptors.add(BearerAuthInterceptor());
    } else {
      this.dio.interceptors.addAll(interceptors);
    }
  }

  void setBearerAuth(String name, String token) {
    if (this.dio.interceptors.any((i) => i is BearerAuthInterceptor)) {
      (this.dio.interceptors.firstWhere((i) => i is BearerAuthInterceptor)
              as BearerAuthInterceptor)
          .tokens[name] = token;
    }
  }

  DefaultApi getDefaultApi() {
    return DefaultApi(dio, serializers);
  }
}
