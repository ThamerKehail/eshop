import 'package:dartz/dartz.dart';
import 'package:eshop/data/network/failure.dart';
import 'package:eshop/data/requests/order_request.dart';
import 'package:eshop/domain/models/order.dart';
import 'package:eshop/domain/repository/repository.dart';
import 'package:eshop/domain/usecase/base_usecase.dart';

class CreateOrderUseCase
    implements BaseUseCase<CreateOrderDomain, OrderRequest> {
  final Repository _repository;

  CreateOrderUseCase(this._repository);

  @override
  Future<Either<Failure, CreateOrderDomain>> call(OrderRequest params) async {
    return await _repository.createOrder(params);
  }
}
