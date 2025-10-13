import 'package:json_annotation/json_annotation.dart';
import 'package:eshop/data/response/category_response.dart';

part 'product_response.g.dart';

@JsonSerializable()
class ProductResponse {
  @JsonKey(name: '_id')
  final String id;
  final String title;
  final String description;
  final double price;
  final int stock;
  final bool isFeatured;
  final bool isOnSale;
  final double discountPercent;
  final String coverImage;
  final CategoryResponse categoryType;
  final String createdAt;
  final String updatedAt;

  ProductResponse({
    required this.id,
    required this.title,
    required this.description,
    required this.price,
    required this.stock,
    required this.isFeatured,
    required this.isOnSale,
    required this.discountPercent,
    required this.coverImage,
    required this.categoryType,
    required this.createdAt,
    required this.updatedAt,
  });

  factory ProductResponse.fromJson(Map<String, dynamic> json) =>
      _$ProductResponseFromJson(json);

  Map<String, dynamic> toJson() => _$ProductResponseToJson(this);
}
