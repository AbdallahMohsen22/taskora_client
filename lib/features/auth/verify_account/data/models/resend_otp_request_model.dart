class ResendOtpRequestModel {
  const ResendOtpRequestModel({
    required this.identifier,
    this.identifierType = 'phone',
  });

  factory ResendOtpRequestModel.fromJson(Map<String, dynamic> json) {
    final email = json['email'] as String?;
    final phone = json['phone'] as String?;
    return ResendOtpRequestModel(
      identifier: email?.isNotEmpty == true ? email! : phone ?? '',
      identifierType: email?.isNotEmpty == true ? 'email' : 'phone',
    );
  }

  final String identifier;
  final String identifierType;

  Map<String, dynamic> toJson() {
    return <String, dynamic>{
      identifierType == 'email' ? 'email' : 'phone': identifier,
    };
  }
}
