import 'package:json_annotation/json_annotation.dart';
import 'package:taskora/features/chat/data/models/chat_common_models.dart';

part 'get_messages_response_model.g.dart';

@JsonSerializable(explicitToJson: true)
class GetMessagesResponseModel {
  final bool? success;
  final String? message;
  final GetMessagesDataModel? data;

  GetMessagesResponseModel({this.success, this.message, this.data});

  factory GetMessagesResponseModel.fromJson(Map<String, dynamic> json) =>
      _$GetMessagesResponseModelFromJson(json);

  Map<String, dynamic> toJson() => _$GetMessagesResponseModelToJson(this);
}

@JsonSerializable(explicitToJson: true)
class GetMessagesDataModel {
  @JsonKey(name: 'current_page')
  final int? currentPage;
  final List<ChatMessage>? data;
  @JsonKey(name: 'first_page_url')
  final String? firstPageUrl;
  final int? from;
  @JsonKey(name: 'last_page')
  final int? lastPage;
  @JsonKey(name: 'last_page_url')
  final String? lastPageUrl;
  @JsonKey(name: 'next_page_url')
  final String? nextPageUrl;
  final String? path;
  @JsonKey(name: 'per_page')
  final int? perPage;
  @JsonKey(name: 'prev_page_url')
  final String? prevPageUrl;
  final int? to;
  final int? total;

  GetMessagesDataModel({
    this.currentPage,
    this.data,
    this.firstPageUrl,
    this.from,
    this.lastPage,
    this.lastPageUrl,
    this.nextPageUrl,
    this.path,
    this.perPage,
    this.prevPageUrl,
    this.to,
    this.total,
  });

  factory GetMessagesDataModel.fromJson(Map<String, dynamic> json) =>
      _$GetMessagesDataModelFromJson(json);

  Map<String, dynamic> toJson() => _$GetMessagesDataModelToJson(this);
}
