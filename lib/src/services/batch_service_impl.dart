import 'package:mx_merchant/src/models/batch/batch_model.dart';
import 'package:mx_merchant/src/models/batch/batch_transaction_response_model.dart';
import 'package:mx_merchant/src/models/batch/get_batches_request_model.dart';
import 'package:mx_merchant/src/models/batch/get_batches_response_model.dart';
import 'package:mx_merchant/src/services/api_service.dart';
import 'package:mx_merchant/src/services/batch_service.dart';
import 'package:mx_merchant/src/utils/throw_error.dart';

class MxBatchServiceImpl implements MxBatchService {
  late ApiService _apiService;
  final String _route = 'checkout/v3/batch';

  MxBatchServiceImpl(ApiService apiService) {
    _apiService = apiService;
  }

  @override
  Future<MxGetBatchesResponseModel> getBatches([MxGetBatchesRequestModel? request]) async {
    final data = request?.toJson() ?? <String, dynamic>{};
    data['merchantId'] = _apiService.merchantId;
    final response = await _apiService.get(_route, query: data);
    if (response.statusCode == 200) {
      return MxGetBatchesResponseModel.fromJson(Map<String, dynamic>.from(response.data));
    } else {
      throw errorParser(response);
    }
  }

  @override
  Future<MxBatchModel> getABatch(int batchId) async {
    final response = await _apiService.get('$_route/$batchId');
    if (response.statusCode == 200) {
      return MxBatchModel.fromJson(Map<String, dynamic>.from(response.data));
    } else {
      throw errorParser(response);
    }
  }

  @override
  Future<MxBatchTransactionResponseModel> getBatchTransactions(int batchId) async {
    final response = await _apiService.get('${_route}payment', query: {'id': batchId});
    if (response.statusCode == 200) {
      return MxBatchTransactionResponseModel.fromJson(Map<String, dynamic>.from(response.data));
    } else {
      throw errorParser(response);
    }
  }

  @override
  Future<bool> closeBatch(int batchId) async {
    final response = await _apiService.put('$_route/$batchId');
    if (response.statusCode == 201) {
      return true;
    } else {
      throw errorParser(response);
    }
  }
}
