//
// AUTO-GENERATED FILE, DO NOT MODIFY!
//

// ignore_for_file: unused_element
import 'package:built_value/built_value.dart';
import 'package:built_value/serializer.dart';

part 'me_ai_results_ai_result_id_patch_request.g.dart';

/// MeAiResultsAiResultIdPatchRequest
///
/// Properties:
/// * [acknowledged] - Status acknowledged: - true: User sudah menekan \"Saya Mengerti\" (notifikasi dianggap sudah dipahami). - false: User belum menekan \"Saya Mengerti\" (notifikasi masih aktif). 
@BuiltValue()
abstract class MeAiResultsAiResultIdPatchRequest implements Built<MeAiResultsAiResultIdPatchRequest, MeAiResultsAiResultIdPatchRequestBuilder> {
  /// Status acknowledged: - true: User sudah menekan \"Saya Mengerti\" (notifikasi dianggap sudah dipahami). - false: User belum menekan \"Saya Mengerti\" (notifikasi masih aktif). 
  @BuiltValueField(wireName: r'acknowledged')
  bool get acknowledged;

  MeAiResultsAiResultIdPatchRequest._();

  factory MeAiResultsAiResultIdPatchRequest([void updates(MeAiResultsAiResultIdPatchRequestBuilder b)]) = _$MeAiResultsAiResultIdPatchRequest;

  @BuiltValueHook(initializeBuilder: true)
  static void _defaults(MeAiResultsAiResultIdPatchRequestBuilder b) => b;

  @BuiltValueSerializer(custom: true)
  static Serializer<MeAiResultsAiResultIdPatchRequest> get serializer => _$MeAiResultsAiResultIdPatchRequestSerializer();
}

class _$MeAiResultsAiResultIdPatchRequestSerializer implements PrimitiveSerializer<MeAiResultsAiResultIdPatchRequest> {
  @override
  final Iterable<Type> types = const [MeAiResultsAiResultIdPatchRequest, _$MeAiResultsAiResultIdPatchRequest];

  @override
  final String wireName = r'MeAiResultsAiResultIdPatchRequest';

  Iterable<Object?> _serializeProperties(
    Serializers serializers,
    MeAiResultsAiResultIdPatchRequest object, {
    FullType specifiedType = FullType.unspecified,
  }) sync* {
    yield r'acknowledged';
    yield serializers.serialize(
      object.acknowledged,
      specifiedType: const FullType(bool),
    );
  }

  @override
  Object serialize(
    Serializers serializers,
    MeAiResultsAiResultIdPatchRequest object, {
    FullType specifiedType = FullType.unspecified,
  }) {
    return _serializeProperties(serializers, object, specifiedType: specifiedType).toList();
  }

  void _deserializeProperties(
    Serializers serializers,
    Object serialized, {
    FullType specifiedType = FullType.unspecified,
    required List<Object?> serializedList,
    required MeAiResultsAiResultIdPatchRequestBuilder result,
    required List<Object?> unhandled,
  }) {
    for (var i = 0; i < serializedList.length; i += 2) {
      final key = serializedList[i] as String;
      final value = serializedList[i + 1];
      switch (key) {
        case r'acknowledged':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType(bool),
          ) as bool;
          result.acknowledged = valueDes;
          break;
        default:
          unhandled.add(key);
          unhandled.add(value);
          break;
      }
    }
  }

  @override
  MeAiResultsAiResultIdPatchRequest deserialize(
    Serializers serializers,
    Object serialized, {
    FullType specifiedType = FullType.unspecified,
  }) {
    final result = MeAiResultsAiResultIdPatchRequestBuilder();
    final serializedList = (serialized as Iterable<Object?>).toList();
    final unhandled = <Object?>[];
    _deserializeProperties(
      serializers,
      serialized,
      specifiedType: specifiedType,
      serializedList: serializedList,
      unhandled: unhandled,
      result: result,
    );
    return result.build();
  }
}

