import 'package:json_annotation/json_annotation.dart';

part 'get_balance_response_model.g.dart';

@JsonSerializable()
class GetBalanceResponseModel {

  GetBalanceResponseModel({
    required this.success,
    required this.message,
    this.data,
  });

  factory GetBalanceResponseModel.fromJson(Map<String, dynamic> json) =>
      _$GetBalanceResponseModelFromJson(json);
  final bool success;
  final String message;
  final BalanceData? data;

  Map<String, dynamic> toJson() => _$GetBalanceResponseModelToJson(this);
}

@JsonSerializable()
class BalanceData {

  BalanceData({
    required this.balance,
    required this.reservedBalance,
  });

  factory BalanceData.fromJson(Map<String, dynamic> json) =>
      _$BalanceDataFromJson(json);
  final String balance;
  @JsonKey(name: 'reserved_balance')
  final String reservedBalance;

  Map<String, dynamic> toJson() => _$BalanceDataToJson(this);
}
