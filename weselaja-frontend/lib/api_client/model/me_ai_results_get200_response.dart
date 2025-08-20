//
// AUTO-GENERATED FILE, DO NOT MODIFY!
//

// ignore_for_file: unused_element
import 'package:built_collection/built_collection.dart';
import 'ai_results.dart';
import 'package:built_value/built_value.dart';
import 'package:built_value/serializer.dart';

part 'me_ai_results_get200_response.g.dart';

/// MeAiResultsGet200Response
///
/// Properties:
/// * [data]
@BuiltValue()
abstract class MeAiResultsGet200Response
    implements
        Built<MeAiResultsGet200Response, MeAiResultsGet200ResponseBuilder> {
  @BuiltValueField(wireName: r'data')
  BuiltList<AiResults>? get data;

  MeAiResultsGet200Response._();

  factory MeAiResultsGet200Response(
          [void updates(MeAiResultsGet200ResponseBuilder b)]) =
      _$MeAiResultsGet200Response;

  @BuiltValueHook(initializeBuilder: true)
  static void _defaults(MeAiResultsGet200ResponseBuilder b) => b;

  @BuiltValueSerializer(custom: true)
  static Serializer<MeAiResultsGet200Response> get serializer =>
      _$MeAiResultsGet200ResponseSerializer();
}

class _$MeAiResultsGet200ResponseSerializer
    implements PrimitiveSerializer<MeAiResultsGet200Response> {
  @override
  final Iterable<Type> types = const [
    MeAiResultsGet200Response,
    _$MeAiResultsGet200Response
  ];

  @override
  final String wireName = r'MeAiResultsGet200Response';

  Iterable<Object?> _serializeProperties(
    Serializers serializers,
    MeAiResultsGet200Response object, {
    FullType specifiedType = FullType.unspecified,
  }) sync* {
    if (object.data != null) {
      yield r'data';
      yield serializers.serialize(
        object.data,
        specifiedType: const FullType(BuiltList, [FullType(AiResults)]),
      );
    }
  }

  @override
  Object serialize(
    Serializers serializers,
    MeAiResultsGet200Response object, {
    FullType specifiedType = FullType.unspecified,
  }) {
    return _serializeProperties(serializers, object,
            specifiedType: specifiedType)
        .toList();
  }

  void _deserializeProperties(
    Serializers serializers,
    Object serialized, {
    FullType specifiedType = FullType.unspecified,
    required List<Object?> serializedList,
    required MeAiResultsGet200ResponseBuilder result,
    required List<Object?> unhandled,
  }) {
    for (var i = 0; i < serializedList.length; i += 2) {
      final key = serializedList[i] as String;
      final value = serializedList[i + 1];
      switch (key) {
        case r'data':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType(BuiltList, [FullType(AiResults)]),
          ) as BuiltList<AiResults>;
          result.data.replace(valueDes);
          break;
        default:
          unhandled.add(key);
          unhandled.add(value);
          break;
      }
    }
  }

  @override
  MeAiResultsGet200Response deserialize(
    Serializers serializers,
    Object serialized, {
    FullType specifiedType = FullType.unspecified,
  }) {
    final result = MeAiResultsGet200ResponseBuilder();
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
