import 'package:eshop/data/mapper.dart/customer_mapper.dart';
import 'package:eshop/data/response/authentication_response.dart';
import 'package:eshop/domain/models/authentication.dart';
import 'package:eshop/domain/models/customer.dart';

extension AuthenticationResponseMapper on AuthenticationResponse {
  // map AuthenticationResponse to Authentication
  Authentication toDomain() {
    return Authentication(
      token: token ?? '',
      customer: customer?.toDomain()??Customer(id: 0, name: '', email: '')
    );
  }
} 