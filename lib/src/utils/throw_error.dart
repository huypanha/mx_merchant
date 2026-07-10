import 'package:dio/dio.dart';

import 'mx_merchant_exception.dart';

MxMerchantException errorParser(Response response) {
  String message = 'MX Merchant API error';
  Map<String, dynamic> data = {};
  if (response.data is Map) {
    if (Map.from(response.data).containsKey('details')) {
      message = Map.from(response.data)['details']?.toString() ?? 'MX Merchant API error';
    } else if (Map.from(response.data).containsKey('message')) {
      message = Map.from(response.data)['message']?.toString() ?? 'MX Merchant API error';
    } else if (Map.from(response.data).containsKey('Message')) {
      message = Map.from(response.data)['Message']?.toString() ?? 'MX Merchant API error';
    }
    data = response.data;
  } else if (response.data is String) {
    message = response.data;
    data = {'data': response.data};
  } else {
    data = {'data': response.data};
  }
  return MxMerchantException(statusCode: response.statusCode ?? 500, message: message, response: data);
}
