// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'me_ai_results_ai_result_id_patch200_response.dart';

// **************************************************************************
// BuiltValueGenerator
// **************************************************************************

class _$MeAiResultsAiResultIdPatch200Response
    extends MeAiResultsAiResultIdPatch200Response {
  @override
  final bool? success;
  @override
  final String? message;

  factory _$MeAiResultsAiResultIdPatch200Response(
          [void Function(MeAiResultsAiResultIdPatch200ResponseBuilder)?
              updates]) =>
      (MeAiResultsAiResultIdPatch200ResponseBuilder()..update(updates))
          ._build();

  _$MeAiResultsAiResultIdPatch200Response._({this.success, this.message})
      : super._();
  @override
  MeAiResultsAiResultIdPatch200Response rebuild(
          void Function(MeAiResultsAiResultIdPatch200ResponseBuilder)
              updates) =>
      (toBuilder()..update(updates)).build();

  @override
  MeAiResultsAiResultIdPatch200ResponseBuilder toBuilder() =>
      MeAiResultsAiResultIdPatch200ResponseBuilder()..replace(this);

  @override
  bool operator ==(Object other) {
    if (identical(other, this)) return true;
    return other is MeAiResultsAiResultIdPatch200Response &&
        success == other.success &&
        message == other.message;
  }

  @override
  int get hashCode {
    var _$hash = 0;
    _$hash = $jc(_$hash, success.hashCode);
    _$hash = $jc(_$hash, message.hashCode);
    _$hash = $jf(_$hash);
    return _$hash;
  }

  @override
  String toString() {
    return (newBuiltValueToStringHelper(
            r'MeAiResultsAiResultIdPatch200Response')
          ..add('success', success)
          ..add('message', message))
        .toString();
  }
}

class MeAiResultsAiResultIdPatch200ResponseBuilder
    implements
        Builder<MeAiResultsAiResultIdPatch200Response,
            MeAiResultsAiResultIdPatch200ResponseBuilder> {
  _$MeAiResultsAiResultIdPatch200Response? _$v;

  bool? _success;
  bool? get success => _$this._success;
  set success(bool? success) => _$this._success = success;

  String? _message;
  String? get message => _$this._message;
  set message(String? message) => _$this._message = message;

  MeAiResultsAiResultIdPatch200ResponseBuilder() {
    MeAiResultsAiResultIdPatch200Response._defaults(this);
  }

  MeAiResultsAiResultIdPatch200ResponseBuilder get _$this {
    final $v = _$v;
    if ($v != null) {
      _success = $v.success;
      _message = $v.message;
      _$v = null;
    }
    return this;
  }

  @override
  void replace(MeAiResultsAiResultIdPatch200Response other) {
    _$v = other as _$MeAiResultsAiResultIdPatch200Response;
  }

  @override
  void update(
      void Function(MeAiResultsAiResultIdPatch200ResponseBuilder)? updates) {
    if (updates != null) updates(this);
  }

  @override
  MeAiResultsAiResultIdPatch200Response build() => _build();

  _$MeAiResultsAiResultIdPatch200Response _build() {
    final _$result = _$v ??
        _$MeAiResultsAiResultIdPatch200Response._(
          success: success,
          message: message,
        );
    replace(_$result);
    return _$result;
  }
}

// ignore_for_file: deprecated_member_use_from_same_package,type=lint
