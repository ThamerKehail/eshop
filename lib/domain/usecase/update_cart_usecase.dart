import 'package:dartz/dartz.dart';
import 'package:eshop/data/network/failure.dart';
import 'package:eshop/domain/models/cart.dart';
import 'package:eshop/domain/repository/repository.dart';
import 'package:eshop/domain/usecase/base_usecase.dart';

class UpdateCartUseCase
    implements BaseUseCase<AddToCartResult, UpdateCartParams> {
  final Repository repository;

  UpdateCartUseCase(this.repository);

  @override
  Future<Either<Failure, AddToCartResult>> call(UpdateCartParams params) async {
    return await repository.updateCart(params.productId, params.quantity);
  }
}

class UpdateCartParams {
  final String productId;
  final int quantity;

  UpdateCartParams({required this.productId, required this.quantity});
}
