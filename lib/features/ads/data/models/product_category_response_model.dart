import 'package:json_annotation/json_annotation.dart';
import 'package:taskora/features/main/home/data/models/categories_response_model.dart';

part 'product_category_response_model.g.dart';

@JsonSerializable()
class ProductCategoryResponseModel {
  final bool? success;
  final String? message;
  final List<CategoryItem>? data;

  ProductCategoryResponseModel({
    this.success,
    this.message,
    this.data,
  });

  factory ProductCategoryResponseModel.fromJson(Map<String, dynamic> json) =>
      _$ProductCategoryResponseModelFromJson(json);

  Map<String, dynamic> toJson() => _$ProductCategoryResponseModelToJson(this);
}
