// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'flash_sale_response.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

FlashSaleResponse _$FlashSaleResponseFromJson(Map<String, dynamic> json) =>
    FlashSaleResponse(
      flashSaleEndTime: json['flash-sale'] as String,
      data: (json['data'] as List<dynamic>)
          .map((e) => ProductResponse.fromJson(e as Map<String, dynamic>))
          .toList(),
    );

Map<String, dynamic> _$FlashSaleResponseToJson(FlashSaleResponse instance) =>
    <String, dynamic>{
      'flash-sale': instance.flashSaleEndTime,
      'data': instance.data,
    };
