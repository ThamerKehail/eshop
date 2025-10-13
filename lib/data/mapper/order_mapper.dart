import 'package:eshop/data/response/order_response.dart';
import 'package:eshop/domain/models/order.dart';

extension OrderResponseMapper on OrderResponse {
  CreateOrderDomain toDomain() {
    return CreateOrderDomain(
      orderNumber: order.orderNumber,
      id: order.id,
      message: message,
    );
  }
}
