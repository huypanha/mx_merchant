class MxGenerateCardTokenRequestModel {
  final String alias;
  final String name;
  final String code;
  final String number;
  final String expiryMonth;
  final String expiryYear;
  final String avsZip;
  final String avsStreet;
  final String cvv;
  final bool isDefault;
  final int customerId;

  MxGenerateCardTokenRequestModel({
    required this.customerId,
    required this.alias,
    required this.name,
    this.code = 'card',
    required this.number,
    required this.expiryMonth,
    required this.expiryYear,
    required this.avsZip,
    required this.avsStreet,
    required this.cvv,
    this.isDefault = false,
  });

  Map<String, dynamic> toBodyJson() {
    return {
      'alias': alias,
      'name': name,
      'code': code,
      'number': number,
      'expiryMonth': expiryMonth,
      'expiryYear': expiryYear,
      'avsZip': avsZip,
      'avsStreet': avsStreet,
      'cvv': cvv,
      'isDefault': isDefault,
    };
  }

  Map<String, dynamic> toQueryJson() {
    return {'id': customerId, 'echo': true};
  }
}
