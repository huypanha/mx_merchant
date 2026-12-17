import 'package:mx_merchant/src/services/api_service.dart';
import 'package:mx_merchant/src/services/batch_service.dart';
import 'package:mx_merchant/src/services/batch_service_impl.dart';
import 'package:mx_merchant/src/services/card_service.dart';
import 'package:mx_merchant/src/services/card_service_impl.dart';
import 'package:mx_merchant/src/services/customer_service.dart';
import 'package:mx_merchant/src/services/customer_service_impl.dart';
import 'package:mx_merchant/src/services/payment_service.dart';
import 'package:mx_merchant/src/services/payment_service_impl.dart';
import 'package:mx_merchant/src/services/terminal_service.dart';
import 'package:mx_merchant/src/services/terminal_service_impl.dart';
import 'package:mx_merchant/src/utils/enums.dart';

class MxMerchant {
  late ApiService _apiService;
  late MxBatchService batch;
  late MxPaymentService payment;
  late MxTerminalService terminal;
  late MxCustomerService customer;
  late MxCardService card;

  MxMerchant({required String consumerKey, required String consumerSecret, required String merchantId, MxMerchantEnvironmentEnum env = .sandbox}) {
    _apiService = ApiService(consumerKey: consumerKey, consumerSecret: consumerSecret, env: env, merchantId: merchantId);
    batch = MxBatchServiceImpl(_apiService);
    payment = MxPaymentServiceImpl(_apiService);
    terminal = MxTerminalServiceImpl(_apiService);
    customer = MxCustomerServiceImpl(_apiService);
    card = MxCardServiceImpl(_apiService);
  }
}
