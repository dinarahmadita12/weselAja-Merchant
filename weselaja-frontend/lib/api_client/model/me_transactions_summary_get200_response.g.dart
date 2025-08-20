// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'me_transactions_summary_get200_response.dart';

// **************************************************************************
// BuiltValueGenerator
// **************************************************************************

class _$MeTransactionsSummaryGet200Response
    extends MeTransactionsSummaryGet200Response {
  @override
  final String? period;
  @override
  final Date? date;
  @override
  final int? totalIncome;
  @override
  final int? totalTransaction;

  factory _$MeTransactionsSummaryGet200Response(
          [void Function(MeTransactionsSummaryGet200ResponseBuilder)?
              updates]) =>
      (MeTransactionsSummaryGet200ResponseBuilder()..update(updates))._build();

  _$MeTransactionsSummaryGet200Response._(
      {this.period, this.date, this.totalIncome, this.totalTransaction})
      : super._();
  @override
  MeTransactionsSummaryGet200Response rebuild(
          void Function(MeTransactionsSummaryGet200ResponseBuilder) updates) =>
      (toBuilder()..update(updates)).build();

  @override
  MeTransactionsSummaryGet200ResponseBuilder toBuilder() =>
      MeTransactionsSummaryGet200ResponseBuilder()..replace(this);

  @override
  bool operator ==(Object other) {
    if (identical(other, this)) return true;
    return other is MeTransactionsSummaryGet200Response &&
        period == other.period &&
        date == other.date &&
        totalIncome == other.totalIncome &&
        totalTransaction == other.totalTransaction;
  }

  @override
  int get hashCode {
    var _$hash = 0;
    _$hash = $jc(_$hash, period.hashCode);
    _$hash = $jc(_$hash, date.hashCode);
    _$hash = $jc(_$hash, totalIncome.hashCode);
    _$hash = $jc(_$hash, totalTransaction.hashCode);
    _$hash = $jf(_$hash);
    return _$hash;
  }

  @override
  String toString() {
    return (newBuiltValueToStringHelper(r'MeTransactionsSummaryGet200Response')
          ..add('period', period)
          ..add('date', date)
          ..add('totalIncome', totalIncome)
          ..add('totalTransaction', totalTransaction))
        .toString();
  }
}

class MeTransactionsSummaryGet200ResponseBuilder
    implements
        Builder<MeTransactionsSummaryGet200Response,
            MeTransactionsSummaryGet200ResponseBuilder> {
  _$MeTransactionsSummaryGet200Response? _$v;

  String? _period;
  String? get period => _$this._period;
  set period(String? period) => _$this._period = period;

  Date? _date;
  Date? get date => _$this._date;
  set date(Date? date) => _$this._date = date;

  int? _totalIncome;
  int? get totalIncome => _$this._totalIncome;
  set totalIncome(int? totalIncome) => _$this._totalIncome = totalIncome;

  int? _totalTransaction;
  int? get totalTransaction => _$this._totalTransaction;
  set totalTransaction(int? totalTransaction) =>
      _$this._totalTransaction = totalTransaction;

  MeTransactionsSummaryGet200ResponseBuilder() {
    MeTransactionsSummaryGet200Response._defaults(this);
  }

  MeTransactionsSummaryGet200ResponseBuilder get _$this {
    final $v = _$v;
    if ($v != null) {
      _period = $v.period;
      _date = $v.date;
      _totalIncome = $v.totalIncome;
      _totalTransaction = $v.totalTransaction;
      _$v = null;
    }
    return this;
  }

  @override
  void replace(MeTransactionsSummaryGet200Response other) {
    _$v = other as _$MeTransactionsSummaryGet200Response;
  }

  @override
  void update(
      void Function(MeTransactionsSummaryGet200ResponseBuilder)? updates) {
    if (updates != null) updates(this);
  }

  @override
  MeTransactionsSummaryGet200Response build() => _build();

  _$MeTransactionsSummaryGet200Response _build() {
    final _$result = _$v ??
        _$MeTransactionsSummaryGet200Response._(
          period: period,
          date: date,
          totalIncome: totalIncome,
          totalTransaction: totalTransaction,
        );
    replace(_$result);
    return _$result;
  }
}

// ignore_for_file: deprecated_member_use_from_same_package,type=lint
