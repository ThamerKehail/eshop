import 'package:dartz/dartz.dart';
import 'package:eshop/data/network/failure.dart';
import 'package:eshop/domain/models/cart.dart';
import 'package:eshop/domain/repository/repository.dart';
import 'package:eshop/domain/usecase/base_usecase.dart';

class GetCartUseCase implements BaseUseCase<CartDomain, void> {
  final Repository repository;

  GetCartUseCase(this.repository);

  @override
  Future<Either<Failure, CartDomain>> call(void params) async {
    return await repository.getCart();
  }
}
