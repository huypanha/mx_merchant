import 'batch_model.dart';
import 'batch_totals_model.dart';

class MxGetBatchesResponseModel {
  final List<MxBatchModel>? records;
  final int recordCount;
  final MxBatchTotalsModel? totals;

  const MxGetBatchesResponseModel({this.records, this.recordCount = 0, this.totals});

  factory MxGetBatchesResponseModel.fromJson(Map<String, dynamic> json) {
    return MxGetBatchesResponseModel(
      records: json['records'] != null ? MxBatchModel.fromJsonArray(json['records']) : null,
      recordCount: int.tryParse(json['recordCount'].toString()) ?? 0,
      totals: json['totals'] != null ? MxBatchTotalsModel.fromJson(Map<String, dynamic>.from(json['totals'])) : null,
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'records': records?.map((e) => e.toJson()).toList(),
      'recordCount': recordCount,
      'totals': totals?.toJson(),
    }..removeWhere((_, v) => v == null);
  }
}
