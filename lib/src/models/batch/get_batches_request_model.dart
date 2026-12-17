import '../../utils/enums.dart';

class MxGetBatchesRequestModel {
  /// Date type filter.
  final MxBatchDateTypeEnum? dateType;

  /// YYYY-MM-DDThh:mm:ssZ (Required for Custom `dateType`)
  final String? startDate;

  /// YYYY-MM-DDThh:mm:ssZ (Required for Custom `dateType`)
  final String? endDate;

  /// Batch status filter.
  final MxBatchStatusEnum? status;

  /// Batch tender type filter.
  final MxBatchTenderEnum? tender;

  /// Minimum amount filter.
  final int? minAmount;

  /// Maximum amount filter.
  final int? maxAmount;

  /// How many records to show.
  final int limit;

  /// Number of records to skip for pagination.
  final int offset;

  MxGetBatchesRequestModel({
    this.dateType,
    this.startDate,
    this.endDate,
    this.status,
    this.tender,
    this.minAmount,
    this.maxAmount,
    this.limit = 50,
    this.offset = 0,
  }) : assert(dateType != .custom || (startDate != null && endDate != null), 'startDate and endDate are required when dateType is Custom'),
       assert(limit > 0, 'limit must be greater than 0'),
       assert(offset >= 0, 'offset must be greater than or equal to 0');

  Map<String, dynamic> toJson() {
    return {
      'dateType': dateType?.name,
      'startDate': startDate,
      'endDate': endDate,
      'status': status?.name,
      'tender': tender?.name,
      'minAmount': minAmount,
      'maxAmount': maxAmount,
      'limit': limit,
      'offset': offset,
    }..removeWhere((_, v) => v == null);
  }
}
