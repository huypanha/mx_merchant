import 'package:mx_merchant/mx_merchant.dart';

abstract class MxCardService {
  Future<MxCardResponseModel> generateCardToken(MxGenerateCardTokenRequestModel request) async {
    throw UnimplementedError();
  }
}
