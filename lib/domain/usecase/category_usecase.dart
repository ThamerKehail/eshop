import 'package:dartz/dartz.dart';
import 'package:eshop/app/di.dart';
import 'package:eshop/data/network/failure.dart';
import 'package:eshop/domain/models/category.dart';
import 'package:eshop/domain/repository/repository.dart';
import 'package:eshop/domain/usecase/base_usecase.dart';

class CategoryUsecase extends BaseUseCase<List<Category>, NoParams> {

  @override
  Future<Either<Failure, List<Category>>> call(NoParams params) {
    return sl<Repository>().getCategories();
  }
}
