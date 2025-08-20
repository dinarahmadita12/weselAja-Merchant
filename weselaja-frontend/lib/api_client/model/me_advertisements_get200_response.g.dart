// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'me_advertisements_get200_response.dart';

// **************************************************************************
// BuiltValueGenerator
// **************************************************************************

class _$MeAdvertisementsGet200Response extends MeAdvertisementsGet200Response {
  @override
  final BuiltList<Advertisements>? data;

  factory _$MeAdvertisementsGet200Response(
          [void Function(MeAdvertisementsGet200ResponseBuilder)? updates]) =>
      (MeAdvertisementsGet200ResponseBuilder()..update(updates))._build();

  _$MeAdvertisementsGet200Response._({this.data}) : super._();
  @override
  MeAdvertisementsGet200Response rebuild(
          void Function(MeAdvertisementsGet200ResponseBuilder) updates) =>
      (toBuilder()..update(updates)).build();

  @override
  MeAdvertisementsGet200ResponseBuilder toBuilder() =>
      MeAdvertisementsGet200ResponseBuilder()..replace(this);

  @override
  bool operator ==(Object other) {
    if (identical(other, this)) return true;
    return other is MeAdvertisementsGet200Response && data == other.data;
  }

  @override
  int get hashCode {
    var _$hash = 0;
    _$hash = $jc(_$hash, data.hashCode);
    _$hash = $jf(_$hash);
    return _$hash;
  }

  @override
  String toString() {
    return (newBuiltValueToStringHelper(r'MeAdvertisementsGet200Response')
          ..add('data', data))
        .toString();
  }
}

class MeAdvertisementsGet200ResponseBuilder
    implements
        Builder<MeAdvertisementsGet200Response,
            MeAdvertisementsGet200ResponseBuilder> {
  _$MeAdvertisementsGet200Response? _$v;

  ListBuilder<Advertisements>? _data;
  ListBuilder<Advertisements> get data =>
      _$this._data ??= ListBuilder<Advertisements>();
  set data(ListBuilder<Advertisements>? data) => _$this._data = data;

  MeAdvertisementsGet200ResponseBuilder() {
    MeAdvertisementsGet200Response._defaults(this);
  }

  MeAdvertisementsGet200ResponseBuilder get _$this {
    final $v = _$v;
    if ($v != null) {
      _data = $v.data?.toBuilder();
      _$v = null;
    }
    return this;
  }

  @override
  void replace(MeAdvertisementsGet200Response other) {
    _$v = other as _$MeAdvertisementsGet200Response;
  }

  @override
  void update(void Function(MeAdvertisementsGet200ResponseBuilder)? updates) {
    if (updates != null) updates(this);
  }

  @override
  MeAdvertisementsGet200Response build() => _build();

  _$MeAdvertisementsGet200Response _build() {
    _$MeAdvertisementsGet200Response _$result;
    try {
      _$result = _$v ??
          _$MeAdvertisementsGet200Response._(
            data: _data?.build(),
          );
    } catch (_) {
      late String _$failedField;
      try {
        _$failedField = 'data';
        _data?.build();
      } catch (e) {
        throw BuiltValueNestedFieldError(
            r'MeAdvertisementsGet200Response', _$failedField, e.toString());
      }
      rethrow;
    }
    replace(_$result);
    return _$result;
  }
}

// ignore_for_file: deprecated_member_use_from_same_package,type=lint
