import 'package:dartz/dartz.dart';
import 'package:eshop/data/network/failure.dart';
import 'package:eshop/domain/models/flash_sale.dart';
import 'package:eshop/domain/repository/repository.dart';
import 'package:eshop/domain/usecase/base_usecase.dart';

class FlashSaleProductsUsecase implements BaseUseCase<FlashSale, NoParams> {
  final Repository repository;

  FlashSaleProductsUsecase(this.repository);

  @override
  Future<Either<Failure, FlashSale>> call(NoParams params) async {
    return await repository.getFlashSaleProducts();
  }
}
