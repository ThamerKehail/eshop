import 'package:json_annotation/json_annotation.dart';

part 'order_request.g.dart';

@JsonSerializable()
class OrderRequest {
  @JsonKey(name: 'shippingAddress')
  final ShippingAddress shippingAddress;

  @JsonKey(name: 'paymentMethod')
  final String paymentMethod;

  @JsonKey(name: 'notes')
  final String notes;

  OrderRequest({
    required this.shippingAddress,
    required this.paymentMethod,
    required this.notes,
  });

  factory OrderRequest.fromJson(Map<String, dynamic> json) =>
      _$OrderRequestFromJson(json);

  Map<String, dynamic> toJson() => _$OrderRequestToJson(this);
}

@JsonSerializable()
class ShippingAddress {
  @JsonKey(name: 'fullName')
  final String fullName;

  @JsonKey(name: 'street')
  final String street;

  @JsonKey(name: 'city')
  final String city;

  @JsonKey(name: 'state')
  final String state;

  @JsonKey(name: 'zipCode')
  final String zipCode;

  @JsonKey(name: 'country')
  final String country;

  @JsonKey(name: 'phone')
  final String phone;

  ShippingAddress({
    required this.fullName,
    required this.street,
    required this.city,
    required this.state,
    required this.zipCode,
    required this.country,
    required this.phone,
  });

  factory ShippingAddress.fromJson(Map<String, dynamic> json) =>
      _$ShippingAddressFromJson(json);

  Map<String, dynamic> toJson() => _$ShippingAddressToJson(this);
}
