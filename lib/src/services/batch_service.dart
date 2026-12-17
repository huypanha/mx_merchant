import '../models/batch/batch_model.dart';
import '../models/batch/batch_transaction_response_model.dart';
import '../models/batch/get_batches_request_model.dart';
import '../models/batch/get_batches_response_model.dart';

/// The full documentation can be found here: https://developer.mxmerchant.com/reference/get-batches
abstract class MxBatchService {
  /// The full documentation can be found here: https://developer.mxmerchant.com/reference/get-batches
  Future<MxGetBatchesResponseModel> getBatches([MxGetBatchesRequestModel? request]) async {
    throw UnimplementedError();
  }

  /// The full documentation can be found here: https://developer.mxmerchant.com/reference/get-a-batch
  /// * [batchId]: The ID of the batch to retrieve
  Future<MxBatchModel> getABatch(int batchId) async {
    throw UnimplementedError();
  }

  /// The full documentation can be found here: https://developer.mxmerchant.com/reference/get-a-batchs-transactions
  /// * [batchId]: The ID of the batch whose transactions to retrieve
  Future<MxBatchTransactionResponseModel> getBatchTransactions(int batchId) async {
    throw UnimplementedError();
  }

  /// The full documentation can be found here: https://developer.mxmerchant.com/reference/close-a-batch
  /// * [batchId]: The ID of the batch to close
  Future<bool> closeBatch(int batchId) async {
    throw UnimplementedError();
  }
}
