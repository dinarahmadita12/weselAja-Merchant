// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'advertisements.dart';

// **************************************************************************
// BuiltValueGenerator
// **************************************************************************

class _$Advertisements extends Advertisements {
  @override
  final String? advertisementId;
  @override
  final String? title;
  @override
  final String? imageUrl;
  @override
  final String? redirectUrl;
  @override
  final Date? startDate;
  @override
  final Date? endDate;
  @override
  final bool? isActive;

  factory _$Advertisements([void Function(AdvertisementsBuilder)? updates]) =>
      (AdvertisementsBuilder()..update(updates))._build();

  _$Advertisements._(
      {this.advertisementId,
      this.title,
      this.imageUrl,
      this.redirectUrl,
      this.startDate,
      this.endDate,
      this.isActive})
      : super._();
  @override
  Advertisements rebuild(void Function(AdvertisementsBuilder) updates) =>
      (toBuilder()..update(updates)).build();

  @override
  AdvertisementsBuilder toBuilder() => AdvertisementsBuilder()..replace(this);

  @override
  bool operator ==(Object other) {
    if (identical(other, this)) return true;
    return other is Advertisements &&
        advertisementId == other.advertisementId &&
        title == other.title &&
        imageUrl == other.imageUrl &&
        redirectUrl == other.redirectUrl &&
        startDate == other.startDate &&
        endDate == other.endDate &&
        isActive == other.isActive;
  }

  @override
  int get hashCode {
    var _$hash = 0;
    _$hash = $jc(_$hash, advertisementId.hashCode);
    _$hash = $jc(_$hash, title.hashCode);
    _$hash = $jc(_$hash, imageUrl.hashCode);
    _$hash = $jc(_$hash, redirectUrl.hashCode);
    _$hash = $jc(_$hash, startDate.hashCode);
    _$hash = $jc(_$hash, endDate.hashCode);
    _$hash = $jc(_$hash, isActive.hashCode);
    _$hash = $jf(_$hash);
    return _$hash;
  }

  @override
  String toString() {
    return (newBuiltValueToStringHelper(r'Advertisements')
          ..add('advertisementId', advertisementId)
          ..add('title', title)
          ..add('imageUrl', imageUrl)
          ..add('redirectUrl', redirectUrl)
          ..add('startDate', startDate)
          ..add('endDate', endDate)
          ..add('isActive', isActive))
        .toString();
  }
}

class AdvertisementsBuilder
    implements Builder<Advertisements, AdvertisementsBuilder> {
  _$Advertisements? _$v;

  String? _advertisementId;
  String? get advertisementId => _$this._advertisementId;
  set advertisementId(String? advertisementId) =>
      _$this._advertisementId = advertisementId;

  String? _title;
  String? get title => _$this._title;
  set title(String? title) => _$this._title = title;

  String? _imageUrl;
  String? get imageUrl => _$this._imageUrl;
  set imageUrl(String? imageUrl) => _$this._imageUrl = imageUrl;

  String? _redirectUrl;
  String? get redirectUrl => _$this._redirectUrl;
  set redirectUrl(String? redirectUrl) => _$this._redirectUrl = redirectUrl;

  Date? _startDate;
  Date? get startDate => _$this._startDate;
  set startDate(Date? startDate) => _$this._startDate = startDate;

  Date? _endDate;
  Date? get endDate => _$this._endDate;
  set endDate(Date? endDate) => _$this._endDate = endDate;

  bool? _isActive;
  bool? get isActive => _$this._isActive;
  set isActive(bool? isActive) => _$this._isActive = isActive;

  AdvertisementsBuilder() {
    Advertisements._defaults(this);
  }

  AdvertisementsBuilder get _$this {
    final $v = _$v;
    if ($v != null) {
      _advertisementId = $v.advertisementId;
      _title = $v.title;
      _imageUrl = $v.imageUrl;
      _redirectUrl = $v.redirectUrl;
      _startDate = $v.startDate;
      _endDate = $v.endDate;
      _isActive = $v.isActive;
      _$v = null;
    }
    return this;
  }

  @override
  void replace(Advertisements other) {
    _$v = other as _$Advertisements;
  }

  @override
  void update(void Function(AdvertisementsBuilder)? updates) {
    if (updates != null) updates(this);
  }

  @override
  Advertisements build() => _build();

  _$Advertisements _build() {
    final _$result = _$v ??
        _$Advertisements._(
          advertisementId: advertisementId,
          title: title,
          imageUrl: imageUrl,
          redirectUrl: redirectUrl,
          startDate: startDate,
          endDate: endDate,
          isActive: isActive,
        );
    replace(_$result);
    return _$result;
  }
}

// ignore_for_file: deprecated_member_use_from_same_package,type=lint
