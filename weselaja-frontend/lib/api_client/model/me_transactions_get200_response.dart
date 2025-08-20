//
// AUTO-GENERATED FILE, DO NOT MODIFY!
//

// ignore_for_file: unused_element
import 'package:built_collection/built_collection.dart';
import 'transactions.dart';
import 'package:built_value/built_value.dart';
import 'package:built_value/serializer.dart';

part 'me_transactions_get200_response.g.dart';

/// MeTransactionsGet200Response
///
/// Properties:
/// * [data] - Daftar transaksi hari ini
@BuiltValue()
abstract class MeTransactionsGet200Response
    implements
        Built<MeTransactionsGet200Response,
            MeTransactionsGet200ResponseBuilder> {
  /// Daftar transaksi hari ini
  @BuiltValueField(wireName: r'data')
  BuiltList<Transactions>? get data;

  MeTransactionsGet200Response._();

  factory MeTransactionsGet200Response(
          [void updates(MeTransactionsGet200ResponseBuilder b)]) =
      _$MeTransactionsGet200Response;

  @BuiltValueHook(initializeBuilder: true)
  static void _defaults(MeTransactionsGet200ResponseBuilder b) => b;

  @BuiltValueSerializer(custom: true)
  static Serializer<MeTransactionsGet200Response> get serializer =>
      _$MeTransactionsGet200ResponseSerializer();
}

class _$MeTransactionsGet200ResponseSerializer
    implements PrimitiveSerializer<MeTransactionsGet200Response> {
  @override
  final Iterable<Type> types = const [
    MeTransactionsGet200Response,
    _$MeTransactionsGet200Response
  ];

  @override
  final String wireName = r'MeTransactionsGet200Response';

  Iterable<Object?> _serializeProperties(
    Serializers serializers,
    MeTransactionsGet200Response object, {
    FullType specifiedType = FullType.unspecified,
  }) sync* {
    if (object.data != null) {
      yield r'data';
      yield serializers.serialize(
        object.data,
        specifiedType: const FullType(BuiltList, [FullType(Transactions)]),
      );
    }
  }

  @override
  Object serialize(
    Serializers serializers,
    MeTransactionsGet200Response object, {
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
    required MeTransactionsGet200ResponseBuilder result,
    required List<Object?> unhandled,
  }) {
    for (var i = 0; i < serializedList.length; i += 2) {
      final key = serializedList[i] as String;
      final value = serializedList[i + 1];
      switch (key) {
        case r'data':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType(BuiltList, [FullType(Transactions)]),
          ) as BuiltList<Transactions>;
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
  MeTransactionsGet200Response deserialize(
    Serializers serializers,
    Object serialized, {
    FullType specifiedType = FullType.unspecified,
  }) {
    final result = MeTransactionsGet200ResponseBuilder();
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
