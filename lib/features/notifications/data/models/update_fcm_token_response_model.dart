class UpdateFcmTokenResponseModel {
  UpdateFcmTokenResponseModel({this.success, this.message, this.data});

  factory UpdateFcmTokenResponseModel.fromJson(Map<String, dynamic> json) {
    return UpdateFcmTokenResponseModel(
      success: json['success'] as bool?,
      message: json['message'] as String?,
      data: json['data'] is Map<String, dynamic>
          ? UpdateFcmTokenData.fromJson(json['data'] as Map<String, dynamic>)
          : null,
    );
  }

  final bool? success;
  final String? message;
  final UpdateFcmTokenData? data;

  @override
  String toString() {
    return 'UpdateFcmTokenResponseModel(success: $success, message: $message, data: $data)';
  }
}

class UpdateFcmTokenData {
  UpdateFcmTokenData({
    this.userId,
    this.tokenPreview,
  });

  factory UpdateFcmTokenData.fromJson(Map<String, dynamic> json) {
    return UpdateFcmTokenData(
      userId: json['user_id'] is int
          ? json['user_id'] as int
          : int.tryParse(json['user_id']?.toString() ?? ''),
      tokenPreview: json['token_preview'] as String?,
    );
  }

  final int? userId;
  final String? tokenPreview;

  @override
  String toString() {
    return 'UpdateFcmTokenData(userId: $userId, tokenPreview: $tokenPreview)';
  }
}
