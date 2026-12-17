class MxBatchTotalsModel {
  final int recordCount;
  final String? netTotal;

  const MxBatchTotalsModel({this.recordCount = 0, this.netTotal});

  factory MxBatchTotalsModel.fromJson(Map<String, dynamic> json) {
    return MxBatchTotalsModel(
      recordCount: int.tryParse(json['recordCount'].toString()) ?? 0,
      netTotal: json['netTotal']?.toString(),
    );
  }

  Map<String, dynamic> toJson() {
    return {'recordCount': recordCount, 'netTotal': netTotal}..removeWhere((_, v) => v == null);
  }
}
