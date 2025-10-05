import 'package:eshop/domain/models/customer.dart';

class Authentication {
  final String token;
  final Customer customer;

  Authentication({
    required this.token,
    required this.customer,
  });
}