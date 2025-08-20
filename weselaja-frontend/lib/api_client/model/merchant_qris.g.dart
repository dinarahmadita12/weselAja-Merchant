// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'merchant_qris.dart';

// **************************************************************************
// BuiltValueGenerator
// **************************************************************************

class _$MerchantQRIS extends MerchantQRIS {
  @override
  final String? merchantName;
  @override
  final String? qrisNmid;
  @override
  final String? qrisImageUrl;

  factory _$MerchantQRIS([void Function(MerchantQRISBuilder)? updates]) =>
      (MerchantQRISBuilder()..update(updates))._build();

  _$MerchantQRIS._({this.merchantName, this.qrisNmid, this.qrisImageUrl})
      : super._();
  @override
  MerchantQRIS rebuild(void Function(MerchantQRISBuilder) updates) =>
      (toBuilder()..update(updates)).build();

  @override
  MerchantQRISBuilder toBuilder() => MerchantQRISBuilder()..replace(this);

  @override
  bool operator ==(Object other) {
    if (identical(other, this)) return true;
    return other is MerchantQRIS &&
        merchantName == other.merchantName &&
        qrisNmid == other.qrisNmid &&
        qrisImageUrl == other.qrisImageUrl;
  }

  @override
  int get hashCode {
    var _$hash = 0;
    _$hash = $jc(_$hash, merchantName.hashCode);
    _$hash = $jc(_$hash, qrisNmid.hashCode);
    _$hash = $jc(_$hash, qrisImageUrl.hashCode);
    _$hash = $jf(_$hash);
    return _$hash;
  }

  @override
  String toString() {
    return (newBuiltValueToStringHelper(r'MerchantQRIS')
          ..add('merchantName', merchantName)
          ..add('qrisNmid', qrisNmid)
          ..add('qrisImageUrl', qrisImageUrl))
        .toString();
  }
}

class MerchantQRISBuilder
    implements Builder<MerchantQRIS, MerchantQRISBuilder> {
  _$MerchantQRIS? _$v;

  String? _merchantName;
  String? get merchantName => _$this._merchantName;
  set merchantName(String? merchantName) => _$this._merchantName = merchantName;

  String? _qrisNmid;
  String? get qrisNmid => _$this._qrisNmid;
  set qrisNmid(String? qrisNmid) => _$this._qrisNmid = qrisNmid;

  String? _qrisImageUrl;
  String? get qrisImageUrl => _$this._qrisImageUrl;
  set qrisImageUrl(String? qrisImageUrl) => _$this._qrisImageUrl = qrisImageUrl;

  MerchantQRISBuilder() {
    MerchantQRIS._defaults(this);
  }

  MerchantQRISBuilder get _$this {
    final $v = _$v;
    if ($v != null) {
      _merchantName = $v.merchantName;
      _qrisNmid = $v.qrisNmid;
      _qrisImageUrl = $v.qrisImageUrl;
      _$v = null;
    }
    return this;
  }

  @override
  void replace(MerchantQRIS other) {
    _$v = other as _$MerchantQRIS;
  }

  @override
  void update(void Function(MerchantQRISBuilder)? updates) {
    if (updates != null) updates(this);
  }

  @override
  MerchantQRIS build() => _build();

  _$MerchantQRIS _build() {
    final _$result = _$v ??
        _$MerchantQRIS._(
          merchantName: merchantName,
          qrisNmid: qrisNmid,
          qrisImageUrl: qrisImageUrl,
        );
    replace(_$result);
    return _$result;
  }
}

// ignore_for_file: deprecated_member_use_from_same_package,type=lint
