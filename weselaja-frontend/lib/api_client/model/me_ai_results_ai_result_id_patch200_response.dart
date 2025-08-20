//
// AUTO-GENERATED FILE, DO NOT MODIFY!
//

// ignore_for_file: unused_element
import 'package:built_value/built_value.dart';
import 'package:built_value/serializer.dart';

part 'me_ai_results_ai_result_id_patch200_response.g.dart';

/// MeAiResultsAiResultIdPatch200Response
///
/// Properties:
/// * [success] 
/// * [message] 
@BuiltValue()
abstract class MeAiResultsAiResultIdPatch200Response implements Built<MeAiResultsAiResultIdPatch200Response, MeAiResultsAiResultIdPatch200ResponseBuilder> {
  @BuiltValueField(wireName: r'success')
  bool? get success;

  @BuiltValueField(wireName: r'message')
  String? get message;

  MeAiResultsAiResultIdPatch200Response._();

  factory MeAiResultsAiResultIdPatch200Response([void updates(MeAiResultsAiResultIdPatch200ResponseBuilder b)]) = _$MeAiResultsAiResultIdPatch200Response;

  @BuiltValueHook(initializeBuilder: true)
  static void _defaults(MeAiResultsAiResultIdPatch200ResponseBuilder b) => b;

  @BuiltValueSerializer(custom: true)
  static Serializer<MeAiResultsAiResultIdPatch200Response> get serializer => _$MeAiResultsAiResultIdPatch200ResponseSerializer();
}

class _$MeAiResultsAiResultIdPatch200ResponseSerializer implements PrimitiveSerializer<MeAiResultsAiResultIdPatch200Response> {
  @override
  final Iterable<Type> types = const [MeAiResultsAiResultIdPatch200Response, _$MeAiResultsAiResultIdPatch200Response];

  @override
  final String wireName = r'MeAiResultsAiResultIdPatch200Response';

  Iterable<Object?> _serializeProperties(
    Serializers serializers,
    MeAiResultsAiResultIdPatch200Response object, {
    FullType specifiedType = FullType.unspecified,
  }) sync* {
    if (object.success != null) {
      yield r'success';
      yield serializers.serialize(
        object.success,
        specifiedType: const FullType(bool),
      );
    }
    if (object.message != null) {
      yield r'message';
      yield serializers.serialize(
        object.message,
        specifiedType: const FullType(String),
      );
    }
  }

  @override
  Object serialize(
    Serializers serializers,
    MeAiResultsAiResultIdPatch200Response object, {
    FullType specifiedType = FullType.unspecified,
  }) {
    return _serializeProperties(serializers, object, specifiedType: specifiedType).toList();
  }

  void _deserializeProperties(
    Serializers serializers,
    Object serialized, {
    FullType specifiedType = FullType.unspecified,
    required List<Object?> serializedList,
    required MeAiResultsAiResultIdPatch200ResponseBuilder result,
    required List<Object?> unhandled,
  }) {
    for (var i = 0; i < serializedList.length; i += 2) {
      final key = serializedList[i] as String;
      final value = serializedList[i + 1];
      switch (key) {
        case r'success':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType(bool),
          ) as bool;
          result.success = valueDes;
          break;
        case r'message':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType(String),
          ) as String;
          result.message = valueDes;
          break;
        default:
          unhandled.add(key);
          unhandled.add(value);
          break;
      }
    }
  }

  @override
  MeAiResultsAiResultIdPatch200Response deserialize(
    Serializers serializers,
    Object serialized, {
    FullType specifiedType = FullType.unspecified,
  }) {
    final result = MeAiResultsAiResultIdPatch200ResponseBuilder();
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

