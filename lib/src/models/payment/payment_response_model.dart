import 'package:collection/collection.dart';
import 'package:mx_merchant/mx_merchant.dart';

class MxPaymentResponseModel {
  final String? created;
  final String? paymentToken;
  final int originalId;
  final int id;
  final String? creatorName;
  final bool isDuplicate;
  final int merchantId;
  final String? device;
  final String? batch;
  final int batchId;
  final MxPaymentTenderTypeEnum? tenderType;
  final String? amount;
  final MxCardResponseModel? cardAccount;
  final String? networkName;
  final MxPosDataModel? posData;
  final bool authOnly;
  final String? authCode;
  final MxPaymentResponseStatusEnum? status;
  final String? meta;
  final MxRiskModel? risk;
  final bool requireSignature;
  final MxCustomerResponseModel? customer;
  final String? settledAmount;
  final String? currency;
  final String? settledCurrency;
  final bool cardPresent;
  final String? authMessage;
  final String? originalAmount;
  final String? availableAuthAmount;
  final String? reference;
  final String? cashbackAmount;
  final MxPaymentTransactionTypeEnum? type;
  final int reviewIndicator;
  final MxPaymentSourceEnum? source;
  final bool shouldGetCreditCardLevel;
  final int responseCode;
  final String issuerResponseCode;
  final String balance;
  final String? tax;
  final String? invoice;
  final String? clientReference;
  final String? replayId;
  final String? tip;

  const MxPaymentResponseModel({
    this.created,
    this.paymentToken,
    this.originalId = 0,
    this.id = 0,
    this.creatorName,
    this.merchantId = 0,
    this.batch,
    this.batchId = 0,
    this.tenderType,
    this.currency,
    this.amount,
    this.cardAccount,
    this.networkName,
    this.posData,
    this.authOnly = true,
    this.authCode,
    this.status,
    this.meta,
    this.risk,
    this.requireSignature = true,
    this.customer,
    this.settledAmount,
    this.settledCurrency,
    this.cardPresent = true,
    this.authMessage,
    this.originalAmount,
    this.availableAuthAmount,
    this.reference,
    this.cashbackAmount,
    this.tax,
    this.invoice,
    this.clientReference,
    this.replayId,
    this.type,
    this.reviewIndicator = 0,
    this.source,
    this.isDuplicate = false,
    this.device,
    this.shouldGetCreditCardLevel = false,
    this.responseCode = 0,
    this.issuerResponseCode = "00",
    this.balance = "0",
    this.tip,
  });

  factory MxPaymentResponseModel.fromJson(Map<String, dynamic> json) {
    return MxPaymentResponseModel(
      created: json['created'].toString(),
      paymentToken: json['paymentToken'],
      originalId: int.tryParse(json['originalId'].toString()) ?? 0,
      id: int.tryParse(json['id'].toString()) ?? 0,
      creatorName: json['creatorName'],
      merchantId: int.tryParse(json['merchantId'].toString()) ?? 0,
      batch: json['batch'],
      batchId: int.tryParse(json['batchId'].toString()) ?? 0,
      tenderType: json['tenderType'] != null
          ? MxPaymentTenderTypeEnum.values.firstWhereOrNull(
              (e) => e.name == json['tenderType'],
            )
          : null,
      currency: json['currency'],
      amount: json['amount'].toString(),
      cardAccount: json['cardAccount'] == null
          ? null
          : MxCardResponseModel.fromJson(json['cardAccount']),
      networkName: json['networkName'],
      posData: json['posData'] != null
          ? MxPosDataModel.fromJson(json['posData'])
          : null,
      authOnly: bool.tryParse(json['authOnly'].toString()) ?? true,
      authCode: json['authCode'],
      status: json['status'] == null
          ? null
          : MxPaymentResponseStatusEnum.values.firstWhereOrNull(
              (e) => e.name == json['status'],
            ),
      meta: json['meta'],
      risk: json['risk'] == null
          ? null
          : MxRiskModel.fromJson(json['risk'] as Map<String, dynamic>),
      requireSignature:
          bool.tryParse(json['requireSignature'].toString()) ?? true,
      customer: json['customer'] == null
          ? null
          : MxCustomerResponseModel.fromJson(
              json['customer'] as Map<String, dynamic>,
            ),
      settledAmount: json['settledAmount'].toString(),
      settledCurrency: json['settledCurrency'],
      cardPresent: bool.tryParse(json['cardPresent'].toString()) ?? true,
      authMessage: json['authMessage'],
      originalAmount: (json['originalAmount'] ?? '').toString(),
      availableAuthAmount: (json['availableAuthAmount'] ?? '').toString(),
      reference: json['reference'].toString(),
      cashbackAmount: (json['cashbackAmount'] ?? '').toString(),
      tax: json['tax'],
      invoice: json['invoice'],
      clientReference: json['clientReference'],
      replayId: (json['replayId'] ?? '').toString(),
      type: json['type'] != null
          ? MxPaymentTransactionTypeEnum.values.firstWhereOrNull(
              (e) => e.name == json['type'],
            )
          : null,
      reviewIndicator: int.tryParse(json['merchantId'].toString()) ?? 0,
      source: json['source'] != null
          ? MxPaymentSourceEnum.values.firstWhereOrNull(
              (e) => e.name == json['source'],
            )
          : null,
      isDuplicate: bool.tryParse(json['isDuplicate'].toString()) ?? false,
      device: json['device'],
      shouldGetCreditCardLevel:
          bool.tryParse(json['shouldGetCreditCardLevel'].toString()) ?? false,
      responseCode: int.tryParse(json['responseCode'].toString()) ?? 0,
      issuerResponseCode: json['IssuerResponseCode'] ?? "00",
      balance: json['balance'] ?? '0',
      tip: json['tip']?.toString(),
    );
  }

  Map<String, dynamic> toJson() => {
    'created': created,
    'paymentToken': paymentToken,
    'originalId': originalId,
    'id': id,
    'creatorName': creatorName,
    'merchantId': merchantId,
    'batch': batch,
    'batchId': batchId,
    'tenderType': tenderType?.name,
    'currency': currency,
    'amount': amount,
    'cardAccount': cardAccount?.toJson(),
    'networkName': networkName,
    'posData': posData?.toJson(),
    'authOnly': authOnly,
    'authCode': authCode,
    'status': status?.name,
    'meta': meta,
    'risk': risk?.toJson(),
    'requireSignature': requireSignature,
    'customer': customer?.toJson(),
    'settledAmount': settledAmount,
    'settledCurrency': settledCurrency,
    'cardPresent': cardPresent,
    'authMessage': authMessage,
    'originalAmount': originalAmount,
    'availableAuthAmount': availableAuthAmount,
    'reference': reference,
    'cashbackAmount': cashbackAmount,
    'tax': tax,
    'invoice': invoice,
    'clientReference': clientReference,
    'replayId': replayId,
    'type': type?.name,
    'reviewIndicator': reviewIndicator,
    'source': source?.name,
    'isDuplicate': isDuplicate,
    'device': device,
    'shouldGetCreditCardLevel': shouldGetCreditCardLevel,
    'responseCode': responseCode,
    'IssuerResponseCode': issuerResponseCode,
    'balance': balance,
    'tip': tip,
  }..removeWhere((_, value) => value == null);
}
