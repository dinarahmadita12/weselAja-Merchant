//
// AUTO-GENERATED FILE, DO NOT MODIFY!
//

// ignore_for_file: unused_import

import 'package:one_of_serializer/any_of_serializer.dart';
import 'package:one_of_serializer/one_of_serializer.dart';
import 'package:built_collection/built_collection.dart';
import 'package:built_value/json_object.dart';
import 'package:built_value/serializer.dart';
import 'package:built_value/standard_json_plugin.dart';
import 'package:built_value/iso_8601_date_time_serializer.dart';
import 'date_serializer.dart';
import 'model/date.dart';

import 'model/advertisements.dart';
import 'model/ai_results.dart';
import 'model/error_response.dart';
import 'model/me_advertisements_get200_response.dart';
import 'model/me_ai_results_ai_result_id_patch200_response.dart';
import 'model/me_ai_results_ai_result_id_patch_request.dart';
import 'model/me_ai_results_get200_response.dart';
import 'model/me_transactions_get200_response.dart';
import 'model/me_transactions_summary_get200_response.dart';
import 'model/merchant_profile.dart';
import 'model/merchant_qris.dart';
import 'model/transactions.dart';

part 'serializers.g.dart';

@SerializersFor([
  Advertisements,
  AiResults,
  ErrorResponse,
  MeAdvertisementsGet200Response,
  MeAiResultsAiResultIdPatch200Response,
  MeAiResultsAiResultIdPatchRequest,
  MeAiResultsGet200Response,
  MeTransactionsGet200Response,
  MeTransactionsSummaryGet200Response,
  MerchantProfile,
  MerchantQRIS,
  Transactions,
])
Serializers serializers = (_$serializers.toBuilder()
      ..add(const OneOfSerializer())
      ..add(const AnyOfSerializer())
      ..add(const DateSerializer())
      ..add(Iso8601DateTimeSerializer()))
    .build();

Serializers standardSerializers =
    (serializers.toBuilder()..addPlugin(StandardJsonPlugin())).build();
