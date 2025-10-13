import 'package:dartz/dartz.dart';
import 'package:eshop/data/network/failure.dart';
import 'package:eshop/domain/models/product.dart';
import 'package:eshop/domain/repository/repository.dart';
import 'package:eshop/domain/usecase/base_usecase.dart';

class NewProductsUsecase implements BaseUseCase<List<Product>, NoParams> {
  final Repository repository;

  NewProductsUsecase(this.repository);

  @override
  Future<Either<Failure, List<Product>>> call(NoParams params) async {
    return await repository.getNewProducts();
  }
}
