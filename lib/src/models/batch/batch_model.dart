import 'package:collection/collection.dart';

import '../../utils/enums.dart';

class MxBatchModel {
  final int id;
  final String? reference;
  final MxBatchStatusEnum? status;
  final String? opened;
  final String? closed;
  final int saleCount;
  final String? saleAmount;
  final String? netTip;
  final int returnCount;
  final String? returnAmount;
  final int netCount;
  final String? netAmount;
  final String? netTotal;
  final String? displayColor;
  final String? processorName;
  final String? device;
  final MxBatchTenderEnum? tenderType;
  final String? closerName;

  const MxBatchModel({
    this.id = 0,
    this.reference,
    this.status,
    this.opened,
    this.closed,
    this.saleCount = 0,
    this.saleAmount,
    this.netTip,
    this.returnCount = 0,
    this.returnAmount,
    this.netCount = 0,
    this.netAmount,
    this.netTotal,
    this.displayColor,
    this.processorName,
    this.device,
    this.tenderType,
    this.closerName,
  });

  factory MxBatchModel.fromJson(Map<String, dynamic> json) {
    return MxBatchModel(
      id: int.tryParse(json['id'].toString()) ?? 0,
      reference: json['reference'],
      status: json['status'] != null ? MxBatchStatusEnum.values.firstWhereOrNull((e) => e.name == json['status']) : null,
      opened: json['opened'],
      closed: json['closed'],
      saleCount: int.tryParse(json['saleCount'].toString()) ?? 0,
      saleAmount: json['saleAmount']?.toString(),
      netTip: json['netTip']?.toString(),
      returnCount: int.tryParse(json['returnCount'].toString()) ?? 0,
      returnAmount: json['returnAmount']?.toString(),
      netCount: int.tryParse(json['netCount'].toString()) ?? 0,
      netAmount: json['netAmount']?.toString(),
      netTotal: json['netTotal']?.toString(),
      displayColor: json['displayColor'],
      processorName: json['processorName'],
      device: json['device'],
      tenderType: json['tenderType'] != null ? MxBatchTenderEnum.values.firstWhereOrNull((e) => e.name == json['tenderType']) : null,
      closerName: json['closerName'],
    );
  }

  static List<MxBatchModel> fromJsonArray(List data) => data.map((e) => MxBatchModel.fromJson(Map<String, dynamic>.from(e))).toList();

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'reference': reference,
      'status': status?.name,
      'opened': opened,
      'closed': closed,
      'saleCount': saleCount,
      'saleAmount': saleAmount,
      'netTip': netTip,
      'returnCount': returnCount,
      'returnAmount': returnAmount,
      'netCount': netCount,
      'netAmount': netAmount,
      'netTotal': netTotal,
      'displayColor': displayColor,
      'processorName': processorName,
      'device': device,
      'tenderType': tenderType?.name,
      'closerName': closerName,
    }..removeWhere((_, v) => v == null);
  }
}
