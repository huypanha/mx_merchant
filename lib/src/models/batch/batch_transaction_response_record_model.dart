import 'package:collection/collection.dart';
import 'package:mx_merchant/mx_merchant.dart';

class MxBatchTransactionRecordModel {
  final String? created;
  final String? paymentToken;
  final int id;
  final String? creatorName;
  final int merchantId;
  final String? batch;
  final int batchId;
  final MxPaymentTenderTypeEnum? tenderType;
  final String? currency;
  final String? amount;
  final MxCardResponseModel? cardAccount;
  final bool authOnly;
  final String? authCode;
  final MxPaymentResponseStatusEnum? status;
  final MxRiskModel? risk;
  final bool requireSignature;
  final String? settledAmount;
  final String? settledCurrency;
  final String? settledDate;
  final bool cardPresent;
  final String? authMessage;
  final String? availableAuthAmount;
  final String? reference;
  final String? tax;
  final String? invoice;
  final String? customerCode;
  final String? customerName;
  final String? clientReference;
  final MxPaymentTransactionTypeEnum? type;
  final bool taxExempt;
  final int reviewIndicator;
  final MxPaymentSourceEnum? source;

  const MxBatchTransactionRecordModel({
    this.created,
    this.paymentToken,
    this.id = 0,
    this.creatorName,
    this.merchantId = 0,
    this.batch,
    this.batchId = 0,
    this.tenderType,
    this.currency,
    this.amount,
    this.cardAccount,
    this.authOnly = true,
    this.authCode,
    this.status,
    this.risk,
    this.requireSignature = true,
    this.settledAmount,
    this.settledCurrency,
    this.settledDate,
    this.cardPresent = true,
    this.authMessage,
    this.availableAuthAmount,
    this.reference,
    this.tax,
    this.invoice,
    this.customerCode,
    this.customerName,
    this.clientReference,
    this.type,
    this.taxExempt = true,
    this.reviewIndicator = 0,
    this.source,
  });

  factory MxBatchTransactionRecordModel.fromJson(Map<String, dynamic> json) {
    return MxBatchTransactionRecordModel(
      created: json['created'],
      paymentToken: json['paymentToken'],
      id: int.tryParse(json['id'].toString()) ?? 0,
      creatorName: json['creatorName'],
      merchantId: int.tryParse(json['merchantId'].toString()) ?? 0,
      batch: json['batch'],
      batchId: int.tryParse(json['batchId'].toString()) ?? 0,
      tenderType: json['tenderType'] != null ? MxPaymentTenderTypeEnum.values.firstWhereOrNull((e) => e.name == json['tenderType']) : null,
      currency: json['currency'],
      amount: json['amount']?.toString(),
      cardAccount: json['cardAccount'] == null ? null : MxCardResponseModel.fromJson(Map<String, dynamic>.from(json['cardAccount'])),
      authOnly: bool.tryParse(json['authOnly'].toString()) ?? true,
      authCode: json['authCode'],
      status: json['status'] != null ? MxPaymentResponseStatusEnum.values.firstWhereOrNull((e) => e.name == json['status']) : null,
      risk: json['risk'] != null ? MxRiskModel.fromJson(Map<String, dynamic>.from(json['risk'])) : null,
      requireSignature: bool.tryParse(json['requireSignature'].toString()) ?? true,
      settledAmount: json['settledAmount']?.toString(),
      settledCurrency: json['settledCurrency'],
      settledDate: json['settledDate'],
      cardPresent: bool.tryParse(json['cardPresent'].toString()) ?? true,
      authMessage: json['authMessage'],
      availableAuthAmount: json['availableAuthAmount']?.toString(),
      reference: json['reference'],
      tax: json['tax']?.toString(),
      invoice: json['invoice'],
      customerCode: json['customerCode'],
      customerName: json['customerName'],
      clientReference: json['clientReference'],
      type: json['type'] != null ? MxPaymentTransactionTypeEnum.values.firstWhereOrNull((e) => e.name == json['type']) : null,
      taxExempt: bool.tryParse(json['taxExempt'].toString()) ?? true,
      reviewIndicator: int.tryParse(json['reviewIndicator'].toString()) ?? 0,
      source: json['source'] != null ? MxPaymentSourceEnum.values.firstWhereOrNull((e) => e.name == json['source']) : null,
    );
  }

  static List<MxBatchTransactionRecordModel> fromJsonArray(List data) =>
      data.map((e) => MxBatchTransactionRecordModel.fromJson(Map<String, dynamic>.from(e))).toList();

  Map<String, dynamic> toJson() {
    return {
      'created': created,
      'paymentToken': paymentToken,
      'id': id,
      'creatorName': creatorName,
      'merchantId': merchantId,
      'batch': batch,
      'batchId': batchId,
      'tenderType': tenderType?.name,
      'currency': currency,
      'amount': amount,
      'cardAccount': cardAccount?.toJson(),
      'authOnly': authOnly,
      'authCode': authCode,
      'status': status?.name,
      'risk': risk?.toJson(),
      'requireSignature': requireSignature,
      'settledAmount': settledAmount,
      'settledCurrency': settledCurrency,
      'settledDate': settledDate,
      'cardPresent': cardPresent,
      'authMessage': authMessage,
      'availableAuthAmount': availableAuthAmount,
      'reference': reference,
      'tax': tax,
      'invoice': invoice,
      'customerCode': customerCode,
      'customerName': customerName,
      'clientReference': clientReference,
      'type': type?.name,
      'taxExempt': taxExempt,
      'reviewIndicator': reviewIndicator,
      'source': source?.name,
    }..removeWhere((_, v) => v == null);
  }
}
