class MxRiskModel {
  final String? cvvResponseCode;
  final String? cvvResponse;
  final bool cvvMatch;
  final String? avsResponseCode;
  final bool avsAddressMatch;
  final bool avsZipMatch;
  final bool avsAccountNameMatchPerformed;
  final String emsResponseCode;

  const MxRiskModel({
    this.cvvResponseCode,
    this.cvvResponse,
    this.cvvMatch = true,
    this.avsResponseCode,
    this.avsAddressMatch = true,
    this.avsZipMatch = true,
    this.avsAccountNameMatchPerformed = false,
    this.emsResponseCode = '',
  });

  factory MxRiskModel.fromJson(Map<String, dynamic> json) {
    return MxRiskModel(
      cvvResponseCode: json['cvvResponseCode'],
      cvvResponse: json['cvvResponse'],
      cvvMatch: bool.tryParse(json['cvvMatch'].toString()) ?? true,
      avsResponseCode: json['avsResponseCode'],
      avsAddressMatch: bool.tryParse(json['avsAddressMatch'].toString()) ?? true,
      avsZipMatch: bool.tryParse(json['avsZipMatch'].toString()) ?? true,
      avsAccountNameMatchPerformed: bool.tryParse(json['avsAccountNameMatchPerformed'].toString()) ?? false,
      emsResponseCode: json['emsResponseCode'] ?? '',
    );
  }

  Map<String, dynamic> toJson() => {
    'cvvResponseCode': cvvResponseCode,
    'cvvResponse': cvvResponse,
    'cvvMatch': cvvMatch,
    'avsResponseCode': avsResponseCode,
    'avsAddressMatch': avsAddressMatch,
    'avsZipMatch': avsZipMatch,
    'avsAccountNameMatchPerformed': avsAccountNameMatchPerformed,
    'emsResponseCode': emsResponseCode,
  }..removeWhere((_, value) => value == null);
}
