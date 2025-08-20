// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'me_ai_results_get200_response.dart';

// **************************************************************************
// BuiltValueGenerator
// **************************************************************************

class _$MeAiResultsGet200Response extends MeAiResultsGet200Response {
  @override
  final BuiltList<AiResults>? data;

  factory _$MeAiResultsGet200Response(
          [void Function(MeAiResultsGet200ResponseBuilder)? updates]) =>
      (MeAiResultsGet200ResponseBuilder()..update(updates))._build();

  _$MeAiResultsGet200Response._({this.data}) : super._();
  @override
  MeAiResultsGet200Response rebuild(
          void Function(MeAiResultsGet200ResponseBuilder) updates) =>
      (toBuilder()..update(updates)).build();

  @override
  MeAiResultsGet200ResponseBuilder toBuilder() =>
      MeAiResultsGet200ResponseBuilder()..replace(this);

  @override
  bool operator ==(Object other) {
    if (identical(other, this)) return true;
    return other is MeAiResultsGet200Response && data == other.data;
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
    return (newBuiltValueToStringHelper(r'MeAiResultsGet200Response')
          ..add('data', data))
        .toString();
  }
}

class MeAiResultsGet200ResponseBuilder
    implements
        Builder<MeAiResultsGet200Response, MeAiResultsGet200ResponseBuilder> {
  _$MeAiResultsGet200Response? _$v;

  ListBuilder<AiResults>? _data;
  ListBuilder<AiResults> get data => _$this._data ??= ListBuilder<AiResults>();
  set data(ListBuilder<AiResults>? data) => _$this._data = data;

  MeAiResultsGet200ResponseBuilder() {
    MeAiResultsGet200Response._defaults(this);
  }

  MeAiResultsGet200ResponseBuilder get _$this {
    final $v = _$v;
    if ($v != null) {
      _data = $v.data?.toBuilder();
      _$v = null;
    }
    return this;
  }

  @override
  void replace(MeAiResultsGet200Response other) {
    _$v = other as _$MeAiResultsGet200Response;
  }

  @override
  void update(void Function(MeAiResultsGet200ResponseBuilder)? updates) {
    if (updates != null) updates(this);
  }

  @override
  MeAiResultsGet200Response build() => _build();

  _$MeAiResultsGet200Response _build() {
    _$MeAiResultsGet200Response _$result;
    try {
      _$result = _$v ??
          _$MeAiResultsGet200Response._(
            data: _data?.build(),
          );
    } catch (_) {
      late String _$failedField;
      try {
        _$failedField = 'data';
        _data?.build();
      } catch (e) {
        throw BuiltValueNestedFieldError(
            r'MeAiResultsGet200Response', _$failedField, e.toString());
      }
      rethrow;
    }
    replace(_$result);
    return _$result;
  }
}

// ignore_for_file: deprecated_member_use_from_same_package,type=lint
