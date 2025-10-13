import 'package:dartz/dartz.dart';
import 'package:eshop/data/network/failure.dart';
import 'package:eshop/domain/models/cart.dart';
import 'package:eshop/domain/repository/repository.dart';
import 'package:eshop/domain/usecase/base_usecase.dart';

class AddToCartUseCase
    implements BaseUseCase<AddToCartResult, AddToCartParams> {
  final Repository repository;

  AddToCartUseCase(this.repository);

  @override
  Future<Either<Failure, AddToCartResult>> call(AddToCartParams params) async {
    return await repository.addToCart(params.productId, params.quantity);
  }
}

class AddToCartParams {
  final String productId;
  final int quantity;

  AddToCartParams({required this.productId, required this.quantity});
}
