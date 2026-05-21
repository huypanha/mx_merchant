import 'package:mx_merchant/src/models/card/generate_card_token_request_model.dart';
import 'package:mx_merchant/src/services/api_service.dart';
import 'package:mx_merchant/src/services/card_service.dart';

import '../models/card/card_response_model.dart';
import '../utils/throw_error.dart';

class MxCardServiceImpl implements MxCardService {
  late ApiService _apiService;
  final String _route = 'checkout/v3/customercardaccount';

  MxCardServiceImpl(ApiService apiService) {
    _apiService = apiService;
  }

  @override
  Future<MxCardResponseModel> generateCardToken(MxGenerateCardTokenRequestModel request) async {
    final response = await _apiService.post(_route, data: request.toBodyJson(), query: request.toQueryJson());
    if (response.statusCode == 201) {
      return MxCardResponseModel.fromJson(Map<String, dynamic>.from(response.data));
    } else {
      throw errorParser(response);
    }
  }
}
