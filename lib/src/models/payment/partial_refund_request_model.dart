import 'package:mx_merchant/src/utils/enums.dart';

class MxPartialRefundRequestModel {
  /// Return amount. Usually negative for return/refund.
  final double amount;

  final String paymentToken;
  final MxPaymentTransactionTypeEnum paymentType;
  final MxPaymentTenderTypeEnum tenderType;
  final bool customerTaxExempt;
  final String? meta;
  final MxPaymentSourceEnum source;

  MxPartialRefundRequestModel({
    required this.amount,
    this.paymentType = .returnTransaction,
    this.tenderType = .card,
    required this.paymentToken,
    this.customerTaxExempt = false,
    this.meta,
    this.source = .api,
  }) : assert(amount < 0, 'amount must be negative for Return payment');

  Map<String, dynamic> toJson() {
    return {
      'amount': amount,
      'paymentType': paymentType.name,
      'tenderType': tenderType.name,
      'paymentToken': paymentToken,
      'customerTaxExempt': customerTaxExempt,
      'meta': meta,
      'source': source.name,
    }..removeWhere((_, v) => v == null);
  }
}
