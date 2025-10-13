// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'product_response.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

ProductResponse _$ProductResponseFromJson(Map<String, dynamic> json) =>
    ProductResponse(
      id: json['_id'] as String,
      title: json['title'] as String,
      description: json['description'] as String,
      price: (json['price'] as num).toDouble(),
      stock: (json['stock'] as num).toInt(),
      isFeatured: json['isFeatured'] as bool,
      isOnSale: json['isOnSale'] as bool,
      discountPercent: (json['discountPercent'] as num).toDouble(),
      coverImage: json['coverImage'] as String,
      categoryType: CategoryResponse.fromJson(
        json['categoryType'] as Map<String, dynamic>,
      ),
      createdAt: json['createdAt'] as String,
      updatedAt: json['updatedAt'] as String,
    );

Map<String, dynamic> _$ProductResponseToJson(ProductResponse instance) =>
    <String, dynamic>{
      '_id': instance.id,
      'title': instance.title,
      'description': instance.description,
      'price': instance.price,
      'stock': instance.stock,
      'isFeatured': instance.isFeatured,
      'isOnSale': instance.isOnSale,
      'discountPercent': instance.discountPercent,
      'coverImage': instance.coverImage,
      'categoryType': instance.categoryType,
      'createdAt': instance.createdAt,
      'updatedAt': instance.updatedAt,
    };
