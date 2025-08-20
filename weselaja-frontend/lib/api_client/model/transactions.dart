//
// AUTO-GENERATED FILE, DO NOT MODIFY!
//

// ignore_for_file: unused_element
import 'package:built_value/built_value.dart';
import 'package:built_value/serializer.dart';

part 'transactions.g.dart';

/// Transactions
///
/// Properties:
/// * [transactionId] - ID transaksi
/// * [webhookReceivedAt] - Waktu transaksi (ISO 8601)
/// * [amount] - Nominal transaksi (dalam rupiah)
/// * [customerName] - nama pengirim (sementara QRIS atau sumber transfer pakai ini dulu)
/// * [epayApprovalCode] - kode terakhir pembayaran
/// * [description] - Deskripsi singkat transaksi
@BuiltValue()
abstract class Transactions implements Built<Transactions, TransactionsBuilder> {
  /// ID transaksi
  @BuiltValueField(wireName: r'transactionId')
  String? get transactionId;

  /// Waktu transaksi (ISO 8601)
  @BuiltValueField(wireName: r'webhookReceivedAt')
  DateTime? get webhookReceivedAt;

  /// Nominal transaksi (dalam rupiah)
  @BuiltValueField(wireName: r'amount')
  int? get amount;

  /// nama pengirim (sementara QRIS atau sumber transfer pakai ini dulu)
  @BuiltValueField(wireName: r'customerName')
  String? get customerName;

  /// kode terakhir pembayaran
  @BuiltValueField(wireName: r'epayApprovalCode')
  String? get epayApprovalCode;

  /// Deskripsi singkat transaksi
  @BuiltValueField(wireName: r'description')
  String? get description;

  Transactions._();

  factory Transactions([void updates(TransactionsBuilder b)]) = _$Transactions;

  @BuiltValueHook(initializeBuilder: true)
  static void _defaults(TransactionsBuilder b) => b;

  @BuiltValueSerializer(custom: true)
  static Serializer<Transactions> get serializer => _$TransactionsSerializer();
}

class _$TransactionsSerializer implements PrimitiveSerializer<Transactions> {
  @override
  final Iterable<Type> types = const [Transactions, _$Transactions];

  @override
  final String wireName = r'Transactions';

  Iterable<Object?> _serializeProperties(
    Serializers serializers,
    Transactions object, {
    FullType specifiedType = FullType.unspecified,
  }) sync* {
    if (object.transactionId != null) {
      yield r'transactionId';
      yield serializers.serialize(
        object.transactionId,
        specifiedType: const FullType(String),
      );
    }
    if (object.webhookReceivedAt != null) {
      yield r'webhookReceivedAt';
      yield serializers.serialize(
        object.webhookReceivedAt,
        specifiedType: const FullType(DateTime),
      );
    }
    if (object.amount != null) {
      yield r'amount';
      yield serializers.serialize(
        object.amount,
        specifiedType: const FullType(int),
      );
    }
    if (object.customerName != null) {
      yield r'customerName';
      yield serializers.serialize(
        object.customerName,
        specifiedType: const FullType(String),
      );
    }
    if (object.epayApprovalCode != null) {
      yield r'epayApprovalCode';
      yield serializers.serialize(
        object.epayApprovalCode,
        specifiedType: const FullType(String),
      );
    }
    if (object.description != null) {
      yield r'description';
      yield serializers.serialize(
        object.description,
        specifiedType: const FullType(String),
      );
    }
  }

  @override
  Object serialize(
    Serializers serializers,
    Transactions object, {
    FullType specifiedType = FullType.unspecified,
  }) {
    return _serializeProperties(serializers, object, specifiedType: specifiedType).toList();
  }

  void _deserializeProperties(
    Serializers serializers,
    Object serialized, {
    FullType specifiedType = FullType.unspecified,
    required List<Object?> serializedList,
    required TransactionsBuilder result,
    required List<Object?> unhandled,
  }) {
    for (var i = 0; i < serializedList.length; i += 2) {
      final key = serializedList[i] as String;
      final value = serializedList[i + 1];
      switch (key) {
        case r'transactionId':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType(String),
          ) as String;
          result.transactionId = valueDes;
          break;
        case r'webhookReceivedAt':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType(DateTime),
          ) as DateTime;
          result.webhookReceivedAt = valueDes;
          break;
        case r'amount':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType(int),
          ) as int;
          result.amount = valueDes;
          break;
        case r'customerName':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType(String),
          ) as String;
          result.customerName = valueDes;
          break;
        case r'epayApprovalCode':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType(String),
          ) as String;
          result.epayApprovalCode = valueDes;
          break;
        case r'description':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType(String),
          ) as String;
          result.description = valueDes;
          break;
        default:
          unhandled.add(key);
          unhandled.add(value);
          break;
      }
    }
  }

  @override
  Transactions deserialize(
    Serializers serializers,
    Object serialized, {
    FullType specifiedType = FullType.unspecified,
  }) {
    final result = TransactionsBuilder();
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

