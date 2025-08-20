// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'ai_results.dart';

// **************************************************************************
// BuiltValueGenerator
// **************************************************************************

const AiResultsAnomalyTypeEnum _$aiResultsAnomalyTypeEnum_anomaly =
    const AiResultsAnomalyTypeEnum._('anomaly');
const AiResultsAnomalyTypeEnum _$aiResultsAnomalyTypeEnum_salesDrop =
    const AiResultsAnomalyTypeEnum._('salesDrop');

AiResultsAnomalyTypeEnum _$aiResultsAnomalyTypeEnumValueOf(String name) {
  switch (name) {
    case 'anomaly':
      return _$aiResultsAnomalyTypeEnum_anomaly;
    case 'salesDrop':
      return _$aiResultsAnomalyTypeEnum_salesDrop;
    default:
      throw ArgumentError(name);
  }
}

final BuiltSet<AiResultsAnomalyTypeEnum> _$aiResultsAnomalyTypeEnumValues =
    BuiltSet<AiResultsAnomalyTypeEnum>(const <AiResultsAnomalyTypeEnum>[
  _$aiResultsAnomalyTypeEnum_anomaly,
  _$aiResultsAnomalyTypeEnum_salesDrop,
]);

Serializer<AiResultsAnomalyTypeEnum> _$aiResultsAnomalyTypeEnumSerializer =
    _$AiResultsAnomalyTypeEnumSerializer();

class _$AiResultsAnomalyTypeEnumSerializer
    implements PrimitiveSerializer<AiResultsAnomalyTypeEnum> {
  static const Map<String, Object> _toWire = const <String, Object>{
    'anomaly': 'anomaly',
    'salesDrop': 'salesDrop',
  };
  static const Map<Object, String> _fromWire = const <Object, String>{
    'anomaly': 'anomaly',
    'salesDrop': 'salesDrop',
  };

  @override
  final Iterable<Type> types = const <Type>[AiResultsAnomalyTypeEnum];
  @override
  final String wireName = 'AiResultsAnomalyTypeEnum';

  @override
  Object serialize(Serializers serializers, AiResultsAnomalyTypeEnum object,
          {FullType specifiedType = FullType.unspecified}) =>
      _toWire[object.name] ?? object.name;

  @override
  AiResultsAnomalyTypeEnum deserialize(
          Serializers serializers, Object serialized,
          {FullType specifiedType = FullType.unspecified}) =>
      AiResultsAnomalyTypeEnum.valueOf(
          _fromWire[serialized] ?? (serialized is String ? serialized : ''));
}

class _$AiResults extends AiResults {
  @override
  final String? aiResultId;
  @override
  final String? merchantId;
  @override
  final DateTime? time;
  @override
  final double? confidenceScore;
  @override
  final bool? acknowledged;
  @override
  final AiResultsAnomalyTypeEnum? anomalyType;
  @override
  final String? description;

  factory _$AiResults([void Function(AiResultsBuilder)? updates]) =>
      (AiResultsBuilder()..update(updates))._build();

  _$AiResults._(
      {this.aiResultId,
      this.merchantId,
      this.time,
      this.confidenceScore,
      this.acknowledged,
      this.anomalyType,
      this.description})
      : super._();
  @override
  AiResults rebuild(void Function(AiResultsBuilder) updates) =>
      (toBuilder()..update(updates)).build();

  @override
  AiResultsBuilder toBuilder() => AiResultsBuilder()..replace(this);

  @override
  bool operator ==(Object other) {
    if (identical(other, this)) return true;
    return other is AiResults &&
        aiResultId == other.aiResultId &&
        merchantId == other.merchantId &&
        time == other.time &&
        confidenceScore == other.confidenceScore &&
        acknowledged == other.acknowledged &&
        anomalyType == other.anomalyType &&
        description == other.description;
  }

  @override
  int get hashCode {
    var _$hash = 0;
    _$hash = $jc(_$hash, aiResultId.hashCode);
    _$hash = $jc(_$hash, merchantId.hashCode);
    _$hash = $jc(_$hash, time.hashCode);
    _$hash = $jc(_$hash, confidenceScore.hashCode);
    _$hash = $jc(_$hash, acknowledged.hashCode);
    _$hash = $jc(_$hash, anomalyType.hashCode);
    _$hash = $jc(_$hash, description.hashCode);
    _$hash = $jf(_$hash);
    return _$hash;
  }

  @override
  String toString() {
    return (newBuiltValueToStringHelper(r'AiResults')
          ..add('aiResultId', aiResultId)
          ..add('merchantId', merchantId)
          ..add('time', time)
          ..add('confidenceScore', confidenceScore)
          ..add('acknowledged', acknowledged)
          ..add('anomalyType', anomalyType)
          ..add('description', description))
        .toString();
  }
}

class AiResultsBuilder implements Builder<AiResults, AiResultsBuilder> {
  _$AiResults? _$v;

  String? _aiResultId;
  String? get aiResultId => _$this._aiResultId;
  set aiResultId(String? aiResultId) => _$this._aiResultId = aiResultId;

  String? _merchantId;
  String? get merchantId => _$this._merchantId;
  set merchantId(String? merchantId) => _$this._merchantId = merchantId;

  DateTime? _time;
  DateTime? get time => _$this._time;
  set time(DateTime? time) => _$this._time = time;

  double? _confidenceScore;
  double? get confidenceScore => _$this._confidenceScore;
  set confidenceScore(double? confidenceScore) =>
      _$this._confidenceScore = confidenceScore;

  bool? _acknowledged;
  bool? get acknowledged => _$this._acknowledged;
  set acknowledged(bool? acknowledged) => _$this._acknowledged = acknowledged;

  AiResultsAnomalyTypeEnum? _anomalyType;
  AiResultsAnomalyTypeEnum? get anomalyType => _$this._anomalyType;
  set anomalyType(AiResultsAnomalyTypeEnum? anomalyType) =>
      _$this._anomalyType = anomalyType;

  String? _description;
  String? get description => _$this._description;
  set description(String? description) => _$this._description = description;

  AiResultsBuilder() {
    AiResults._defaults(this);
  }

  AiResultsBuilder get _$this {
    final $v = _$v;
    if ($v != null) {
      _aiResultId = $v.aiResultId;
      _merchantId = $v.merchantId;
      _time = $v.time;
      _confidenceScore = $v.confidenceScore;
      _acknowledged = $v.acknowledged;
      _anomalyType = $v.anomalyType;
      _description = $v.description;
      _$v = null;
    }
    return this;
  }

  @override
  void replace(AiResults other) {
    _$v = other as _$AiResults;
  }

  @override
  void update(void Function(AiResultsBuilder)? updates) {
    if (updates != null) updates(this);
  }

  @override
  AiResults build() => _build();

  _$AiResults _build() {
    final _$result = _$v ??
        _$AiResults._(
          aiResultId: aiResultId,
          merchantId: merchantId,
          time: time,
          confidenceScore: confidenceScore,
          acknowledged: acknowledged,
          anomalyType: anomalyType,
          description: description,
        );
    replace(_$result);
    return _$result;
  }
}

// ignore_for_file: deprecated_member_use_from_same_package,type=lint
