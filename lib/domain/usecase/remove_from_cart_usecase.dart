import 'package:dartz/dartz.dart';
import 'package:eshop/data/network/failure.dart';
import 'package:eshop/domain/models/cart.dart';
import 'package:eshop/domain/repository/repository.dart';
import 'package:eshop/domain/usecase/base_usecase.dart';

class RemoveFromCartUseCase implements BaseUseCase<AddToCartResult, String> {
  final Repository repository;

  RemoveFromCartUseCase(this.repository);

  @override
  Future<Either<Failure, AddToCartResult>> call(String productId) async {
    return await repository.removeFromCart(productId);
  }
}
