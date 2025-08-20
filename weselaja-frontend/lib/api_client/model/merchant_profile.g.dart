// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'merchant_profile.dart';

// **************************************************************************
// BuiltValueGenerator
// **************************************************************************

class _$MerchantProfile extends MerchantProfile {
  @override
  final String? merchantId;
  @override
  final String? merchantName;
  @override
  final String? businessCategory;
  @override
  final String? openTime;
  @override
  final String? closeTime;
  @override
  final String? email;
  @override
  final String? phone;
  @override
  final String? address;
  @override
  final String? mapsUrl;

  factory _$MerchantProfile([void Function(MerchantProfileBuilder)? updates]) =>
      (MerchantProfileBuilder()..update(updates))._build();

  _$MerchantProfile._(
      {this.merchantId,
      this.merchantName,
      this.businessCategory,
      this.openTime,
      this.closeTime,
      this.email,
      this.phone,
      this.address,
      this.mapsUrl})
      : super._();
  @override
  MerchantProfile rebuild(void Function(MerchantProfileBuilder) updates) =>
      (toBuilder()..update(updates)).build();

  @override
  MerchantProfileBuilder toBuilder() => MerchantProfileBuilder()..replace(this);

  @override
  bool operator ==(Object other) {
    if (identical(other, this)) return true;
    return other is MerchantProfile &&
        merchantId == other.merchantId &&
        merchantName == other.merchantName &&
        businessCategory == other.businessCategory &&
        openTime == other.openTime &&
        closeTime == other.closeTime &&
        email == other.email &&
        phone == other.phone &&
        address == other.address &&
        mapsUrl == other.mapsUrl;
  }

  @override
  int get hashCode {
    var _$hash = 0;
    _$hash = $jc(_$hash, merchantId.hashCode);
    _$hash = $jc(_$hash, merchantName.hashCode);
    _$hash = $jc(_$hash, businessCategory.hashCode);
    _$hash = $jc(_$hash, openTime.hashCode);
    _$hash = $jc(_$hash, closeTime.hashCode);
    _$hash = $jc(_$hash, email.hashCode);
    _$hash = $jc(_$hash, phone.hashCode);
    _$hash = $jc(_$hash, address.hashCode);
    _$hash = $jc(_$hash, mapsUrl.hashCode);
    _$hash = $jf(_$hash);
    return _$hash;
  }

  @override
  String toString() {
    return (newBuiltValueToStringHelper(r'MerchantProfile')
          ..add('merchantId', merchantId)
          ..add('merchantName', merchantName)
          ..add('businessCategory', businessCategory)
          ..add('openTime', openTime)
          ..add('closeTime', closeTime)
          ..add('email', email)
          ..add('phone', phone)
          ..add('address', address)
          ..add('mapsUrl', mapsUrl))
        .toString();
  }
}

class MerchantProfileBuilder
    implements Builder<MerchantProfile, MerchantProfileBuilder> {
  _$MerchantProfile? _$v;

  String? _merchantId;
  String? get merchantId => _$this._merchantId;
  set merchantId(String? merchantId) => _$this._merchantId = merchantId;

  String? _merchantName;
  String? get merchantName => _$this._merchantName;
  set merchantName(String? merchantName) => _$this._merchantName = merchantName;

  String? _businessCategory;
  String? get businessCategory => _$this._businessCategory;
  set businessCategory(String? businessCategory) =>
      _$this._businessCategory = businessCategory;

  String? _openTime;
  String? get openTime => _$this._openTime;
  set openTime(String? openTime) => _$this._openTime = openTime;

  String? _closeTime;
  String? get closeTime => _$this._closeTime;
  set closeTime(String? closeTime) => _$this._closeTime = closeTime;

  String? _email;
  String? get email => _$this._email;
  set email(String? email) => _$this._email = email;

  String? _phone;
  String? get phone => _$this._phone;
  set phone(String? phone) => _$this._phone = phone;

  String? _address;
  String? get address => _$this._address;
  set address(String? address) => _$this._address = address;

  String? _mapsUrl;
  String? get mapsUrl => _$this._mapsUrl;
  set mapsUrl(String? mapsUrl) => _$this._mapsUrl = mapsUrl;

  MerchantProfileBuilder() {
    MerchantProfile._defaults(this);
  }

  MerchantProfileBuilder get _$this {
    final $v = _$v;
    if ($v != null) {
      _merchantId = $v.merchantId;
      _merchantName = $v.merchantName;
      _businessCategory = $v.businessCategory;
      _openTime = $v.openTime;
      _closeTime = $v.closeTime;
      _email = $v.email;
      _phone = $v.phone;
      _address = $v.address;
      _mapsUrl = $v.mapsUrl;
      _$v = null;
    }
    return this;
  }

  @override
  void replace(MerchantProfile other) {
    _$v = other as _$MerchantProfile;
  }

  @override
  void update(void Function(MerchantProfileBuilder)? updates) {
    if (updates != null) updates(this);
  }

  @override
  MerchantProfile build() => _build();

  _$MerchantProfile _build() {
    final _$result = _$v ??
        _$MerchantProfile._(
          merchantId: merchantId,
          merchantName: merchantName,
          businessCategory: businessCategory,
          openTime: openTime,
          closeTime: closeTime,
          email: email,
          phone: phone,
          address: address,
          mapsUrl: mapsUrl,
        );
    replace(_$result);
    return _$result;
  }
}

// ignore_for_file: deprecated_member_use_from_same_package,type=lint
