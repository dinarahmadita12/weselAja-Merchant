// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'me_transactions_get200_response.dart';

// **************************************************************************
// BuiltValueGenerator
// **************************************************************************

class _$MeTransactionsGet200Response extends MeTransactionsGet200Response {
  @override
  final BuiltList<Transactions>? data;

  factory _$MeTransactionsGet200Response(
          [void Function(MeTransactionsGet200ResponseBuilder)? updates]) =>
      (MeTransactionsGet200ResponseBuilder()..update(updates))._build();

  _$MeTransactionsGet200Response._({this.data}) : super._();
  @override
  MeTransactionsGet200Response rebuild(
          void Function(MeTransactionsGet200ResponseBuilder) updates) =>
      (toBuilder()..update(updates)).build();

  @override
  MeTransactionsGet200ResponseBuilder toBuilder() =>
      MeTransactionsGet200ResponseBuilder()..replace(this);

  @override
  bool operator ==(Object other) {
    if (identical(other, this)) return true;
    return other is MeTransactionsGet200Response && data == other.data;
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
    return (newBuiltValueToStringHelper(r'MeTransactionsGet200Response')
          ..add('data', data))
        .toString();
  }
}

class MeTransactionsGet200ResponseBuilder
    implements
        Builder<MeTransactionsGet200Response,
            MeTransactionsGet200ResponseBuilder> {
  _$MeTransactionsGet200Response? _$v;

  ListBuilder<Transactions>? _data;
  ListBuilder<Transactions> get data =>
      _$this._data ??= ListBuilder<Transactions>();
  set data(ListBuilder<Transactions>? data) => _$this._data = data;

  MeTransactionsGet200ResponseBuilder() {
    MeTransactionsGet200Response._defaults(this);
  }

  MeTransactionsGet200ResponseBuilder get _$this {
    final $v = _$v;
    if ($v != null) {
      _data = $v.data?.toBuilder();
      _$v = null;
    }
    return this;
  }

  @override
  void replace(MeTransactionsGet200Response other) {
    _$v = other as _$MeTransactionsGet200Response;
  }

  @override
  void update(void Function(MeTransactionsGet200ResponseBuilder)? updates) {
    if (updates != null) updates(this);
  }

  @override
  MeTransactionsGet200Response build() => _build();

  _$MeTransactionsGet200Response _build() {
    _$MeTransactionsGet200Response _$result;
    try {
      _$result = _$v ??
          _$MeTransactionsGet200Response._(
            data: _data?.build(),
          );
    } catch (_) {
      late String _$failedField;
      try {
        _$failedField = 'data';
        _data?.build();
      } catch (e) {
        throw BuiltValueNestedFieldError(
            r'MeTransactionsGet200Response', _$failedField, e.toString());
      }
      rethrow;
    }
    replace(_$result);
    return _$result;
  }
}

// ignore_for_file: deprecated_member_use_from_same_package,type=lint
