import 'package:eshop/data/response/category_response.dart';
import 'package:eshop/domain/models/category.dart';

extension CategoryResponseMapper on CategoryResponse {
  Category toDomain() {
    return Category(
      id: id ?? 0,
      name: name,
      description: description ?? '',
      images: images ?? [],
    );
  }
}