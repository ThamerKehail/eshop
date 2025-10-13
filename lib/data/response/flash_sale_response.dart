import 'package:json_annotation/json_annotation.dart';
import 'package:eshop/data/response/product_response.dart';

part 'flash_sale_response.g.dart';

@JsonSerializable()
class FlashSaleResponse {
  @JsonKey(name: 'flash-sale')
  final String flashSaleEndTime;

  final List<ProductResponse> data;

  const FlashSaleResponse({required this.flashSaleEndTime, required this.data});

  factory FlashSaleResponse.fromJson(Map<String, dynamic> json) =>
      _$FlashSaleResponseFromJson(json);

  Map<String, dynamic> toJson() => _$FlashSaleResponseToJson(this);
}
