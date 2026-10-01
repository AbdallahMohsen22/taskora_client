class VerifyAccountRequestModel {
  const VerifyAccountRequestModel({
    required this.identifier,
    required this.otp,
    this.identifierType = 'phone',
    this.fcmDeviceToken,
  });

  factory VerifyAccountRequestModel.fromJson(Map<String, dynamic> json) {
    final email = json['email'] as String?;
    final phone = json['phone'] as String?;
    return VerifyAccountRequestModel(
      identifier: email?.isNotEmpty == true ? email! : phone ?? '',
      identifierType: email?.isNotEmpty == true ? 'email' : 'phone',
      otp: json['otp'] ?? '',
      fcmDeviceToken: json['fcm_device_token'],
    );
  }

  final String identifier;
  final String identifierType;
  final String otp;
  final String? fcmDeviceToken;

  Map<String, dynamic> toJson() {
    final map = <String, dynamic>{
      identifierType == 'email' ? 'email' : 'phone': identifier,
      'otp': otp,
    };
    if (fcmDeviceToken != null && fcmDeviceToken!.isNotEmpty) {
      map['fcm_device_token'] = fcmDeviceToken!;
    }
    return map;
  }
}
