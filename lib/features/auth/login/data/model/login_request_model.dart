class LoginRequestModel {
  LoginRequestModel({
    this.email,
    this.phoneNumber,
  });

  final String? email;
  final String? phoneNumber;

  Map<String, dynamic> toJson() {
    final data = <String, dynamic>{};

    if (email != null && email!.isNotEmpty) {
      data['email'] = email;
    }

    if (phoneNumber != null && phoneNumber!.isNotEmpty) {
      data['phone'] = phoneNumber;
    }

    return data;
  }
}
