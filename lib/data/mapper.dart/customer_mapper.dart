import 'package:eshop/data/response/customer_response.dart';
import 'package:eshop/domain/models/customer.dart';
import 'package:eshop/presentation/resources/strings_manager.dart';

extension   CustomerResponseMapper on CustomerResponse {
  // map CustomerResponse to Customer
  Customer toDomain() {
    return Customer(
      id: id ?? 0,
      name: name ?? StringsManager.empty,
      email: email ?? StringsManager.empty,
    );
  }
}