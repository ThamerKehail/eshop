import 'package:json_annotation/json_annotation.dart';
part 'category_response.g.dart';
@JsonSerializable()
class CategoryResponse {
  @JsonKey(name: 'id')
  final int ?id;
  @JsonKey(name: 'name')
  final String name;
  @JsonKey(name: 'description')
  final String ?description;
  @JsonKey(name: 'images')
  final List<String> ?images;

  CategoryResponse({
    required this.id,
    required this.name,
    required this.description,
    required this.images,
  });

  factory CategoryResponse.fromJson(Map<String, dynamic> json) =>
      _$CategoryResponseFromJson(json);

  Map<String, dynamic> toJson() => _$CategoryResponseToJson(this);
}
