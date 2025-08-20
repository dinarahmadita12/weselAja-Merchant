//
// AUTO-GENERATED FILE, DO NOT MODIFY!
//

// ignore_for_file: unused_element
import 'package:built_value/built_value.dart';
import 'package:built_value/serializer.dart';

part 'merchant_profile.g.dart';

/// MerchantProfile
///
/// Properties:
/// * [merchantId] - ID merchant
/// * [merchantName] - Nama Usaha
/// * [businessCategory] - Jenis Usaha
/// * [openTime] - Jam Buka
/// * [closeTime] - Jam tutup
/// * [email] - Email
/// * [phone] - Nomor Telepon
/// * [address] - Alamat lengkap
/// * [mapsUrl] - Tautan ke lokasi di Google Maps
@BuiltValue()
abstract class MerchantProfile implements Built<MerchantProfile, MerchantProfileBuilder> {
  /// ID merchant
  @BuiltValueField(wireName: r'merchantId')
  String? get merchantId;

  /// Nama Usaha
  @BuiltValueField(wireName: r'merchantName')
  String? get merchantName;

  /// Jenis Usaha
  @BuiltValueField(wireName: r'businessCategory')
  String? get businessCategory;

  /// Jam Buka
  @BuiltValueField(wireName: r'openTime')
  String? get openTime;

  /// Jam tutup
  @BuiltValueField(wireName: r'closeTime')
  String? get closeTime;

  /// Email
  @BuiltValueField(wireName: r'email')
  String? get email;

  /// Nomor Telepon
  @BuiltValueField(wireName: r'phone')
  String? get phone;

  /// Alamat lengkap
  @BuiltValueField(wireName: r'address')
  String? get address;

  /// Tautan ke lokasi di Google Maps
  @BuiltValueField(wireName: r'mapsUrl')
  String? get mapsUrl;

  MerchantProfile._();

  factory MerchantProfile([void updates(MerchantProfileBuilder b)]) = _$MerchantProfile;

  @BuiltValueHook(initializeBuilder: true)
  static void _defaults(MerchantProfileBuilder b) => b;

  @BuiltValueSerializer(custom: true)
  static Serializer<MerchantProfile> get serializer => _$MerchantProfileSerializer();
}

class _$MerchantProfileSerializer implements PrimitiveSerializer<MerchantProfile> {
  @override
  final Iterable<Type> types = const [MerchantProfile, _$MerchantProfile];

  @override
  final String wireName = r'MerchantProfile';

  Iterable<Object?> _serializeProperties(
    Serializers serializers,
    MerchantProfile object, {
    FullType specifiedType = FullType.unspecified,
  }) sync* {
    if (object.merchantId != null) {
      yield r'merchantId';
      yield serializers.serialize(
        object.merchantId,
        specifiedType: const FullType(String),
      );
    }
    if (object.merchantName != null) {
      yield r'merchantName';
      yield serializers.serialize(
        object.merchantName,
        specifiedType: const FullType(String),
      );
    }
    if (object.businessCategory != null) {
      yield r'businessCategory';
      yield serializers.serialize(
        object.businessCategory,
        specifiedType: const FullType(String),
      );
    }
    if (object.openTime != null) {
      yield r'openTime';
      yield serializers.serialize(
        object.openTime,
        specifiedType: const FullType(String),
      );
    }
    if (object.closeTime != null) {
      yield r'closeTime';
      yield serializers.serialize(
        object.closeTime,
        specifiedType: const FullType(String),
      );
    }
    if (object.email != null) {
      yield r'email';
      yield serializers.serialize(
        object.email,
        specifiedType: const FullType(String),
      );
    }
    if (object.phone != null) {
      yield r'phone';
      yield serializers.serialize(
        object.phone,
        specifiedType: const FullType(String),
      );
    }
    if (object.address != null) {
      yield r'address';
      yield serializers.serialize(
        object.address,
        specifiedType: const FullType(String),
      );
    }
    if (object.mapsUrl != null) {
      yield r'mapsUrl';
      yield serializers.serialize(
        object.mapsUrl,
        specifiedType: const FullType(String),
      );
    }
  }

  @override
  Object serialize(
    Serializers serializers,
    MerchantProfile object, {
    FullType specifiedType = FullType.unspecified,
  }) {
    return _serializeProperties(serializers, object, specifiedType: specifiedType).toList();
  }

  void _deserializeProperties(
    Serializers serializers,
    Object serialized, {
    FullType specifiedType = FullType.unspecified,
    required List<Object?> serializedList,
    required MerchantProfileBuilder result,
    required List<Object?> unhandled,
  }) {
    for (var i = 0; i < serializedList.length; i += 2) {
      final key = serializedList[i] as String;
      final value = serializedList[i + 1];
      switch (key) {
        case r'merchantId':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType(String),
          ) as String;
          result.merchantId = valueDes;
          break;
        case r'merchantName':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType(String),
          ) as String;
          result.merchantName = valueDes;
          break;
        case r'businessCategory':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType(String),
          ) as String;
          result.businessCategory = valueDes;
          break;
        case r'openTime':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType(String),
          ) as String;
          result.openTime = valueDes;
          break;
        case r'closeTime':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType(String),
          ) as String;
          result.closeTime = valueDes;
          break;
        case r'email':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType(String),
          ) as String;
          result.email = valueDes;
          break;
        case r'phone':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType(String),
          ) as String;
          result.phone = valueDes;
          break;
        case r'address':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType(String),
          ) as String;
          result.address = valueDes;
          break;
        case r'mapsUrl':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType(String),
          ) as String;
          result.mapsUrl = valueDes;
          break;
        default:
          unhandled.add(key);
          unhandled.add(value);
          break;
      }
    }
  }

  @override
  MerchantProfile deserialize(
    Serializers serializers,
    Object serialized, {
    FullType specifiedType = FullType.unspecified,
  }) {
    final result = MerchantProfileBuilder();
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

