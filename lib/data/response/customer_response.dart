import 'package:json_annotation/json_annotation.dart';
part 'customer_response.g.dart';
@JsonSerializable()
class CustomerResponse {
  @JsonKey(name: 'id')
  int? id;
  @JsonKey(name: 'name')
  String? name;
  @JsonKey(name: 'email')
  String? email;

  CustomerResponse({this.id, this.name, this.email});

  factory CustomerResponse.fromJson(Map<String, dynamic> json) =>
      _$CustomerResponseFromJson(json);

  Map<String, dynamic> toJson() => _$CustomerResponseToJson(this);
}