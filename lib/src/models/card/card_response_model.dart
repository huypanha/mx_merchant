class MxCardResponseModel {
  final int id;
  final String? cardType;
  final String? entryMode;
  final String? last4;
  final String? cardId;
  final String? token;
  final String? expiryMonth;
  final String? expiryYear;
  final String? name;
  final bool hasContract;
  final bool cardPresent;
  final bool isDebit;
  final bool isCorp;
  final bool isDefault;
  final String? created;
  final String? alias;
  final String? avsStreet;
  final String? avsZip;

  const MxCardResponseModel({
    this.id = 0,
    this.cardType,
    this.entryMode,
    this.last4,
    this.cardId,
    this.token,
    this.expiryMonth,
    this.expiryYear,
    this.hasContract = false,
    this.cardPresent = true,
    this.name,
    this.isDebit = false,
    this.isCorp = false,
    this.isDefault = false,
    this.created,
    this.alias,
    this.avsStreet,
    this.avsZip,
  });

  factory MxCardResponseModel.fromJson(Map<String, dynamic> json) {
    return MxCardResponseModel(
      id: int.tryParse(json['id'].toString()) ?? 0,
      cardType: json['cardType'],
      entryMode: json['entryMode'],
      last4: json['last4'],
      cardId: json['cardId'],
      token: json['token'],
      expiryMonth: json['expiryMonth'],
      expiryYear: json['expiryYear'],
      name: json['name'],
      hasContract: bool.tryParse(json['hasContract'].toString()) ?? false,
      cardPresent: bool.tryParse(json['cardPresent'].toString()) ?? true,
      isDebit: bool.tryParse(json['isDebit'].toString()) ?? false,
      isCorp: bool.tryParse(json['isCorp'].toString()) ?? false,
      isDefault: bool.tryParse(json['isDefault'].toString()) ?? false,
      created: json['created'],
      alias: json['alias'],
      avsStreet: json['avsStreet'],
      avsZip: json['avsZip'],
    );
  }

  Map<String, dynamic> toJson() => {
    'id': id,
    'cardType': cardType,
    'entryMode': entryMode,
    'last4': last4,
    'cardId': cardId,
    'token': token,
    'expiryMonth': expiryMonth,
    'expiryYear': expiryYear,
    'name': name,
    'hasContract': hasContract,
    'cardPresent': cardPresent,
    'isDebit': isDebit,
    'isCorp': isCorp,
    'isDefault': isDefault,
    'created': created,
    'alias': alias,
    'avsStreet': avsStreet,
    'avsZip': avsZip,
  }..removeWhere((_, value) => value == null);
}
