//
// AUTO-GENERATED FILE, DO NOT MODIFY!
//

// ignore_for_file: unused_element
import 'advertisements.dart';
import 'package:built_collection/built_collection.dart';
import 'package:built_value/built_value.dart';
import 'package:built_value/serializer.dart';

part 'me_advertisements_get200_response.g.dart';

/// MeAdvertisementsGet200Response
///
/// Properties:
/// * [data]
@BuiltValue()
abstract class MeAdvertisementsGet200Response
    implements
        Built<MeAdvertisementsGet200Response,
            MeAdvertisementsGet200ResponseBuilder> {
  @BuiltValueField(wireName: r'data')
  BuiltList<Advertisements>? get data;

  MeAdvertisementsGet200Response._();

  factory MeAdvertisementsGet200Response(
          [void updates(MeAdvertisementsGet200ResponseBuilder b)]) =
      _$MeAdvertisementsGet200Response;

  @BuiltValueHook(initializeBuilder: true)
  static void _defaults(MeAdvertisementsGet200ResponseBuilder b) => b;

  @BuiltValueSerializer(custom: true)
  static Serializer<MeAdvertisementsGet200Response> get serializer =>
      _$MeAdvertisementsGet200ResponseSerializer();
}

class _$MeAdvertisementsGet200ResponseSerializer
    implements PrimitiveSerializer<MeAdvertisementsGet200Response> {
  @override
  final Iterable<Type> types = const [
    MeAdvertisementsGet200Response,
    _$MeAdvertisementsGet200Response
  ];

  @override
  final String wireName = r'MeAdvertisementsGet200Response';

  Iterable<Object?> _serializeProperties(
    Serializers serializers,
    MeAdvertisementsGet200Response object, {
    FullType specifiedType = FullType.unspecified,
  }) sync* {
    if (object.data != null) {
      yield r'data';
      yield serializers.serialize(
        object.data,
        specifiedType: const FullType(BuiltList, [FullType(Advertisements)]),
      );
    }
  }

  @override
  Object serialize(
    Serializers serializers,
    MeAdvertisementsGet200Response object, {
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
    required MeAdvertisementsGet200ResponseBuilder result,
    required List<Object?> unhandled,
  }) {
    for (var i = 0; i < serializedList.length; i += 2) {
      final key = serializedList[i] as String;
      final value = serializedList[i + 1];
      switch (key) {
        case r'data':
          final valueDes = serializers.deserialize(
            value,
            specifiedType:
                const FullType(BuiltList, [FullType(Advertisements)]),
          ) as BuiltList<Advertisements>;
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
  MeAdvertisementsGet200Response deserialize(
    Serializers serializers,
    Object serialized, {
    FullType specifiedType = FullType.unspecified,
  }) {
    final result = MeAdvertisementsGet200ResponseBuilder();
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
