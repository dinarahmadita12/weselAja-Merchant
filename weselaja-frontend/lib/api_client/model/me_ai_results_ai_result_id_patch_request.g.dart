// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'me_ai_results_ai_result_id_patch_request.dart';

// **************************************************************************
// BuiltValueGenerator
// **************************************************************************

class _$MeAiResultsAiResultIdPatchRequest
    extends MeAiResultsAiResultIdPatchRequest {
  @override
  final bool acknowledged;

  factory _$MeAiResultsAiResultIdPatchRequest(
          [void Function(MeAiResultsAiResultIdPatchRequestBuilder)? updates]) =>
      (MeAiResultsAiResultIdPatchRequestBuilder()..update(updates))._build();

  _$MeAiResultsAiResultIdPatchRequest._({required this.acknowledged})
      : super._();
  @override
  MeAiResultsAiResultIdPatchRequest rebuild(
          void Function(MeAiResultsAiResultIdPatchRequestBuilder) updates) =>
      (toBuilder()..update(updates)).build();

  @override
  MeAiResultsAiResultIdPatchRequestBuilder toBuilder() =>
      MeAiResultsAiResultIdPatchRequestBuilder()..replace(this);

  @override
  bool operator ==(Object other) {
    if (identical(other, this)) return true;
    return other is MeAiResultsAiResultIdPatchRequest &&
        acknowledged == other.acknowledged;
  }

  @override
  int get hashCode {
    var _$hash = 0;
    _$hash = $jc(_$hash, acknowledged.hashCode);
    _$hash = $jf(_$hash);
    return _$hash;
  }

  @override
  String toString() {
    return (newBuiltValueToStringHelper(r'MeAiResultsAiResultIdPatchRequest')
          ..add('acknowledged', acknowledged))
        .toString();
  }
}

class MeAiResultsAiResultIdPatchRequestBuilder
    implements
        Builder<MeAiResultsAiResultIdPatchRequest,
            MeAiResultsAiResultIdPatchRequestBuilder> {
  _$MeAiResultsAiResultIdPatchRequest? _$v;

  bool? _acknowledged;
  bool? get acknowledged => _$this._acknowledged;
  set acknowledged(bool? acknowledged) => _$this._acknowledged = acknowledged;

  MeAiResultsAiResultIdPatchRequestBuilder() {
    MeAiResultsAiResultIdPatchRequest._defaults(this);
  }

  MeAiResultsAiResultIdPatchRequestBuilder get _$this {
    final $v = _$v;
    if ($v != null) {
      _acknowledged = $v.acknowledged;
      _$v = null;
    }
    return this;
  }

  @override
  void replace(MeAiResultsAiResultIdPatchRequest other) {
    _$v = other as _$MeAiResultsAiResultIdPatchRequest;
  }

  @override
  void update(
      void Function(MeAiResultsAiResultIdPatchRequestBuilder)? updates) {
    if (updates != null) updates(this);
  }

  @override
  MeAiResultsAiResultIdPatchRequest build() => _build();

  _$MeAiResultsAiResultIdPatchRequest _build() {
    final _$result = _$v ??
        _$MeAiResultsAiResultIdPatchRequest._(
          acknowledged: BuiltValueNullFieldError.checkNotNull(acknowledged,
              r'MeAiResultsAiResultIdPatchRequest', 'acknowledged'),
        );
    replace(_$result);
    return _$result;
  }
}

// ignore_for_file: deprecated_member_use_from_same_package,type=lint
