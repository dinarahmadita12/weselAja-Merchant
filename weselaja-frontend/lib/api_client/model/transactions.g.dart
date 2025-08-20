// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'transactions.dart';

// **************************************************************************
// BuiltValueGenerator
// **************************************************************************

class _$Transactions extends Transactions {
  @override
  final String? transactionId;
  @override
  final DateTime? webhookReceivedAt;
  @override
  final int? amount;
  @override
  final String? customerName;
  @override
  final String? epayApprovalCode;
  @override
  final String? description;

  factory _$Transactions([void Function(TransactionsBuilder)? updates]) =>
      (TransactionsBuilder()..update(updates))._build();

  _$Transactions._(
      {this.transactionId,
      this.webhookReceivedAt,
      this.amount,
      this.customerName,
      this.epayApprovalCode,
      this.description})
      : super._();
  @override
  Transactions rebuild(void Function(TransactionsBuilder) updates) =>
      (toBuilder()..update(updates)).build();

  @override
  TransactionsBuilder toBuilder() => TransactionsBuilder()..replace(this);

  @override
  bool operator ==(Object other) {
    if (identical(other, this)) return true;
    return other is Transactions &&
        transactionId == other.transactionId &&
        webhookReceivedAt == other.webhookReceivedAt &&
        amount == other.amount &&
        customerName == other.customerName &&
        epayApprovalCode == other.epayApprovalCode &&
        description == other.description;
  }

  @override
  int get hashCode {
    var _$hash = 0;
    _$hash = $jc(_$hash, transactionId.hashCode);
    _$hash = $jc(_$hash, webhookReceivedAt.hashCode);
    _$hash = $jc(_$hash, amount.hashCode);
    _$hash = $jc(_$hash, customerName.hashCode);
    _$hash = $jc(_$hash, epayApprovalCode.hashCode);
    _$hash = $jc(_$hash, description.hashCode);
    _$hash = $jf(_$hash);
    return _$hash;
  }

  @override
  String toString() {
    return (newBuiltValueToStringHelper(r'Transactions')
          ..add('transactionId', transactionId)
          ..add('webhookReceivedAt', webhookReceivedAt)
          ..add('amount', amount)
          ..add('customerName', customerName)
          ..add('epayApprovalCode', epayApprovalCode)
          ..add('description', description))
        .toString();
  }
}

class TransactionsBuilder
    implements Builder<Transactions, TransactionsBuilder> {
  _$Transactions? _$v;

  String? _transactionId;
  String? get transactionId => _$this._transactionId;
  set transactionId(String? transactionId) =>
      _$this._transactionId = transactionId;

  DateTime? _webhookReceivedAt;
  DateTime? get webhookReceivedAt => _$this._webhookReceivedAt;
  set webhookReceivedAt(DateTime? webhookReceivedAt) =>
      _$this._webhookReceivedAt = webhookReceivedAt;

  int? _amount;
  int? get amount => _$this._amount;
  set amount(int? amount) => _$this._amount = amount;

  String? _customerName;
  String? get customerName => _$this._customerName;
  set customerName(String? customerName) => _$this._customerName = customerName;

  String? _epayApprovalCode;
  String? get epayApprovalCode => _$this._epayApprovalCode;
  set epayApprovalCode(String? epayApprovalCode) =>
      _$this._epayApprovalCode = epayApprovalCode;

  String? _description;
  String? get description => _$this._description;
  set description(String? description) => _$this._description = description;

  TransactionsBuilder() {
    Transactions._defaults(this);
  }

  TransactionsBuilder get _$this {
    final $v = _$v;
    if ($v != null) {
      _transactionId = $v.transactionId;
      _webhookReceivedAt = $v.webhookReceivedAt;
      _amount = $v.amount;
      _customerName = $v.customerName;
      _epayApprovalCode = $v.epayApprovalCode;
      _description = $v.description;
      _$v = null;
    }
    return this;
  }

  @override
  void replace(Transactions other) {
    _$v = other as _$Transactions;
  }

  @override
  void update(void Function(TransactionsBuilder)? updates) {
    if (updates != null) updates(this);
  }

  @override
  Transactions build() => _build();

  _$Transactions _build() {
    final _$result = _$v ??
        _$Transactions._(
          transactionId: transactionId,
          webhookReceivedAt: webhookReceivedAt,
          amount: amount,
          customerName: customerName,
          epayApprovalCode: epayApprovalCode,
          description: description,
        );
    replace(_$result);
    return _$result;
  }
}

// ignore_for_file: deprecated_member_use_from_same_package,type=lint
