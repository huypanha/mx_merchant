import 'batch_transaction_response_record_model.dart';

class MxBatchTransactionResponseModel {
  final List<MxBatchTransactionRecordModel>? records;
  final int recordCount;

  const MxBatchTransactionResponseModel({this.records, this.recordCount = 0});

  factory MxBatchTransactionResponseModel.fromJson(Map<String, dynamic> json) {
    return MxBatchTransactionResponseModel(
      records: json['records'] != null ? MxBatchTransactionRecordModel.fromJsonArray(json['records']) : null,
      recordCount: int.tryParse(json['recordCount'].toString()) ?? 0,
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'records': records?.map((e) => e.toJson()).toList(),
      'recordCount': recordCount,
    }..removeWhere((_, v) => v == null);
  }
}
