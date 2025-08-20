//
// AUTO-GENERATED FILE, DO NOT MODIFY!
//

// ignore_for_file: unused_element
import 'date.dart';
import 'package:built_value/built_value.dart';
import 'package:built_value/serializer.dart';

part 'me_transactions_summary_get200_response.g.dart';

/// MeTransactionsSummaryGet200Response
///
/// Properties:
/// * [period] - Periode yang ditampilkan
/// * [date] - Tanggal ringkasan transaksi
/// * [totalIncome] - Total uang masuk hari ini (dalam rupiah)
/// * [totalTransaction] - Total transaksi hari ini
@BuiltValue()
abstract class MeTransactionsSummaryGet200Response
    implements
        Built<MeTransactionsSummaryGet200Response,
            MeTransactionsSummaryGet200ResponseBuilder> {
  /// Periode yang ditampilkan
  @BuiltValueField(wireName: r'period')
  String? get period;

  /// Tanggal ringkasan transaksi
  @BuiltValueField(wireName: r'date')
  Date? get date;

  /// Total uang masuk hari ini (dalam rupiah)
  @BuiltValueField(wireName: r'totalIncome')
  int? get totalIncome;

  /// Total transaksi hari ini
  @BuiltValueField(wireName: r'totalTransaction')
  int? get totalTransaction;

  MeTransactionsSummaryGet200Response._();

  factory MeTransactionsSummaryGet200Response(
          [void updates(MeTransactionsSummaryGet200ResponseBuilder b)]) =
      _$MeTransactionsSummaryGet200Response;

  @BuiltValueHook(initializeBuilder: true)
  static void _defaults(MeTransactionsSummaryGet200ResponseBuilder b) => b;

  @BuiltValueSerializer(custom: true)
  static Serializer<MeTransactionsSummaryGet200Response> get serializer =>
      _$MeTransactionsSummaryGet200ResponseSerializer();
}

class _$MeTransactionsSummaryGet200ResponseSerializer
    implements PrimitiveSerializer<MeTransactionsSummaryGet200Response> {
  @override
  final Iterable<Type> types = const [
    MeTransactionsSummaryGet200Response,
    _$MeTransactionsSummaryGet200Response
  ];

  @override
  final String wireName = r'MeTransactionsSummaryGet200Response';

  Iterable<Object?> _serializeProperties(
    Serializers serializers,
    MeTransactionsSummaryGet200Response object, {
    FullType specifiedType = FullType.unspecified,
  }) sync* {
    if (object.period != null) {
      yield r'period';
      yield serializers.serialize(
        object.period,
        specifiedType: const FullType(String),
      );
    }
    if (object.date != null) {
      yield r'date';
      yield serializers.serialize(
        object.date,
        specifiedType: const FullType(Date),
      );
    }
    if (object.totalIncome != null) {
      yield r'totalIncome';
      yield serializers.serialize(
        object.totalIncome,
        specifiedType: const FullType(int),
      );
    }
    if (object.totalTransaction != null) {
      yield r'totalTransaction';
      yield serializers.serialize(
        object.totalTransaction,
        specifiedType: const FullType(int),
      );
    }
  }

  @override
  Object serialize(
    Serializers serializers,
    MeTransactionsSummaryGet200Response object, {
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
    required MeTransactionsSummaryGet200ResponseBuilder result,
    required List<Object?> unhandled,
  }) {
    for (var i = 0; i < serializedList.length; i += 2) {
      final key = serializedList[i] as String;
      final value = serializedList[i + 1];
      switch (key) {
        case r'period':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType(String),
          ) as String;
          result.period = valueDes;
          break;
        case r'date':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType(Date),
          ) as Date;
          result.date = valueDes;
          break;
        case r'totalIncome':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType(int),
          ) as int;
          result.totalIncome = valueDes;
          break;
        case r'totalTransaction':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType(int),
          ) as int;
          result.totalTransaction = valueDes;
          break;
        default:
          unhandled.add(key);
          unhandled.add(value);
          break;
      }
    }
  }

  @override
  MeTransactionsSummaryGet200Response deserialize(
    Serializers serializers,
    Object serialized, {
    FullType specifiedType = FullType.unspecified,
  }) {
    final result = MeTransactionsSummaryGet200ResponseBuilder();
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
