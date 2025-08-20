//
// AUTO-GENERATED FILE, DO NOT MODIFY!
//

// ignore_for_file: unused_element
import 'package:built_collection/built_collection.dart';
import 'package:built_value/built_value.dart';
import 'package:built_value/serializer.dart';

part 'ai_results.g.dart';

/// AiResults
///
/// Properties:
/// * [aiResultId] - ID dari AI Result
/// * [merchantId] - ID dari merchant
/// * [time] - Waktu deteksi anomali
/// * [confidenceScore] - Tingkat keyakinan AI (0-1)
/// * [acknowledged] - Status acknowledged notifikasi anomali
/// * [anomalyType] - Jenis hasil AI (deteksi anomali atau penurunan penjualan)
/// * [description] - Penjelasan anomali
@BuiltValue()
abstract class AiResults implements Built<AiResults, AiResultsBuilder> {
  /// ID dari AI Result
  @BuiltValueField(wireName: r'aiResultId')
  String? get aiResultId;

  /// ID dari merchant
  @BuiltValueField(wireName: r'merchantId')
  String? get merchantId;

  /// Waktu deteksi anomali
  @BuiltValueField(wireName: r'time')
  DateTime? get time;

  /// Tingkat keyakinan AI (0-1)
  @BuiltValueField(wireName: r'confidenceScore')
  double? get confidenceScore;

  /// Status acknowledged notifikasi anomali
  @BuiltValueField(wireName: r'acknowledged')
  bool? get acknowledged;

  /// Jenis hasil AI (deteksi anomali atau penurunan penjualan)
  @BuiltValueField(wireName: r'anomalyType')
  AiResultsAnomalyTypeEnum? get anomalyType;
  // enum anomalyTypeEnum {  anomaly,  salesDrop,  };

  /// Penjelasan anomali
  @BuiltValueField(wireName: r'description')
  String? get description;

  AiResults._();

  factory AiResults([void updates(AiResultsBuilder b)]) = _$AiResults;

  @BuiltValueHook(initializeBuilder: true)
  static void _defaults(AiResultsBuilder b) => b;

  @BuiltValueSerializer(custom: true)
  static Serializer<AiResults> get serializer => _$AiResultsSerializer();
}

class _$AiResultsSerializer implements PrimitiveSerializer<AiResults> {
  @override
  final Iterable<Type> types = const [AiResults, _$AiResults];

  @override
  final String wireName = r'AiResults';

  Iterable<Object?> _serializeProperties(
    Serializers serializers,
    AiResults object, {
    FullType specifiedType = FullType.unspecified,
  }) sync* {
    if (object.aiResultId != null) {
      yield r'aiResultId';
      yield serializers.serialize(
        object.aiResultId,
        specifiedType: const FullType(String),
      );
    }
    if (object.merchantId != null) {
      yield r'merchantId';
      yield serializers.serialize(
        object.merchantId,
        specifiedType: const FullType(String),
      );
    }
    if (object.time != null) {
      yield r'time';
      yield serializers.serialize(
        object.time,
        specifiedType: const FullType(DateTime),
      );
    }
    if (object.confidenceScore != null) {
      yield r'confidenceScore';
      yield serializers.serialize(
        object.confidenceScore,
        specifiedType: const FullType(double),
      );
    }
    if (object.acknowledged != null) {
      yield r'acknowledged';
      yield serializers.serialize(
        object.acknowledged,
        specifiedType: const FullType(bool),
      );
    }
    if (object.anomalyType != null) {
      yield r'anomalyType';
      yield serializers.serialize(
        object.anomalyType,
        specifiedType: const FullType(AiResultsAnomalyTypeEnum),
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
    AiResults object, {
    FullType specifiedType = FullType.unspecified,
  }) {
    return _serializeProperties(serializers, object, specifiedType: specifiedType).toList();
  }

  void _deserializeProperties(
    Serializers serializers,
    Object serialized, {
    FullType specifiedType = FullType.unspecified,
    required List<Object?> serializedList,
    required AiResultsBuilder result,
    required List<Object?> unhandled,
  }) {
    for (var i = 0; i < serializedList.length; i += 2) {
      final key = serializedList[i] as String;
      final value = serializedList[i + 1];
      switch (key) {
        case r'aiResultId':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType(String),
          ) as String;
          result.aiResultId = valueDes;
          break;
        case r'merchantId':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType(String),
          ) as String;
          result.merchantId = valueDes;
          break;
        case r'time':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType(DateTime),
          ) as DateTime;
          result.time = valueDes;
          break;
        case r'confidenceScore':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType(double),
          ) as double;
          result.confidenceScore = valueDes;
          break;
        case r'acknowledged':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType(bool),
          ) as bool;
          result.acknowledged = valueDes;
          break;
        case r'anomalyType':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType(AiResultsAnomalyTypeEnum),
          ) as AiResultsAnomalyTypeEnum;
          result.anomalyType = valueDes;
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
  AiResults deserialize(
    Serializers serializers,
    Object serialized, {
    FullType specifiedType = FullType.unspecified,
  }) {
    final result = AiResultsBuilder();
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

class AiResultsAnomalyTypeEnum extends EnumClass {

  /// Jenis hasil AI (deteksi anomali atau penurunan penjualan)
  @BuiltValueEnumConst(wireName: r'anomaly')
  static const AiResultsAnomalyTypeEnum anomaly = _$aiResultsAnomalyTypeEnum_anomaly;
  /// Jenis hasil AI (deteksi anomali atau penurunan penjualan)
  @BuiltValueEnumConst(wireName: r'salesDrop')
  static const AiResultsAnomalyTypeEnum salesDrop = _$aiResultsAnomalyTypeEnum_salesDrop;

  static Serializer<AiResultsAnomalyTypeEnum> get serializer => _$aiResultsAnomalyTypeEnumSerializer;

  const AiResultsAnomalyTypeEnum._(String name): super(name);

  static BuiltSet<AiResultsAnomalyTypeEnum> get values => _$aiResultsAnomalyTypeEnumValues;
  static AiResultsAnomalyTypeEnum valueOf(String name) => _$aiResultsAnomalyTypeEnumValueOf(name);
}

