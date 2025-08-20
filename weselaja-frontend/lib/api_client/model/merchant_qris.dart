//
// AUTO-GENERATED FILE, DO NOT MODIFY!
//

// ignore_for_file: unused_element
import 'package:built_value/built_value.dart';
import 'package:built_value/serializer.dart';

part 'merchant_qris.g.dart';

/// MerchantQRIS
///
/// Properties:
/// * [merchantName] - Nama merchant/warung
/// * [qrisNmid] - National Merchant ID (NMID)
/// * [qrisImageUrl] - URL gambar QRIS (PNG/JPG)
@BuiltValue()
abstract class MerchantQRIS implements Built<MerchantQRIS, MerchantQRISBuilder> {
  /// Nama merchant/warung
  @BuiltValueField(wireName: r'merchantName')
  String? get merchantName;

  /// National Merchant ID (NMID)
  @BuiltValueField(wireName: r'qrisNmid')
  String? get qrisNmid;

  /// URL gambar QRIS (PNG/JPG)
  @BuiltValueField(wireName: r'qrisImageUrl')
  String? get qrisImageUrl;

  MerchantQRIS._();

  factory MerchantQRIS([void updates(MerchantQRISBuilder b)]) = _$MerchantQRIS;

  @BuiltValueHook(initializeBuilder: true)
  static void _defaults(MerchantQRISBuilder b) => b;

  @BuiltValueSerializer(custom: true)
  static Serializer<MerchantQRIS> get serializer => _$MerchantQRISSerializer();
}

class _$MerchantQRISSerializer implements PrimitiveSerializer<MerchantQRIS> {
  @override
  final Iterable<Type> types = const [MerchantQRIS, _$MerchantQRIS];

  @override
  final String wireName = r'MerchantQRIS';

  Iterable<Object?> _serializeProperties(
    Serializers serializers,
    MerchantQRIS object, {
    FullType specifiedType = FullType.unspecified,
  }) sync* {
    if (object.merchantName != null) {
      yield r'merchantName';
      yield serializers.serialize(
        object.merchantName,
        specifiedType: const FullType(String),
      );
    }
    if (object.qrisNmid != null) {
      yield r'qrisNmid';
      yield serializers.serialize(
        object.qrisNmid,
        specifiedType: const FullType(String),
      );
    }
    if (object.qrisImageUrl != null) {
      yield r'qrisImageUrl';
      yield serializers.serialize(
        object.qrisImageUrl,
        specifiedType: const FullType(String),
      );
    }
  }

  @override
  Object serialize(
    Serializers serializers,
    MerchantQRIS object, {
    FullType specifiedType = FullType.unspecified,
  }) {
    return _serializeProperties(serializers, object, specifiedType: specifiedType).toList();
  }

  void _deserializeProperties(
    Serializers serializers,
    Object serialized, {
    FullType specifiedType = FullType.unspecified,
    required List<Object?> serializedList,
    required MerchantQRISBuilder result,
    required List<Object?> unhandled,
  }) {
    for (var i = 0; i < serializedList.length; i += 2) {
      final key = serializedList[i] as String;
      final value = serializedList[i + 1];
      switch (key) {
        case r'merchantName':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType(String),
          ) as String;
          result.merchantName = valueDes;
          break;
        case r'qrisNmid':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType(String),
          ) as String;
          result.qrisNmid = valueDes;
          break;
        case r'qrisImageUrl':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType(String),
          ) as String;
          result.qrisImageUrl = valueDes;
          break;
        default:
          unhandled.add(key);
          unhandled.add(value);
          break;
      }
    }
  }

  @override
  MerchantQRIS deserialize(
    Serializers serializers,
    Object serialized, {
    FullType specifiedType = FullType.unspecified,
  }) {
    final result = MerchantQRISBuilder();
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

