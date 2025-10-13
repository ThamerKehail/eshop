import 'package:dartz/dartz.dart';
import 'package:eshop/data/network/failure.dart';
import 'package:eshop/domain/models/my_orders.dart';
import 'package:eshop/domain/repository/repository.dart';
import 'package:eshop/domain/usecase/base_usecase.dart';

class GetMyOrdersUseCase implements BaseUseCase<MyOrdersDomain, NoParams> {
  final Repository repository;

  GetMyOrdersUseCase(this.repository);

  @override
  Future<Either<Failure, MyOrdersDomain>> call(NoParams params) async {
    return await repository.getMyOrders();
  }
}
