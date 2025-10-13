import 'package:dartz/dartz.dart';
import 'package:eshop/app/di.dart';
import 'package:eshop/data/network/failure.dart';
import 'package:eshop/data/requests/register_request.dart';
import 'package:eshop/domain/models/authentication.dart';
import 'package:eshop/domain/repository/repository.dart';
import 'package:eshop/domain/usecase/base_usecase.dart';

class RegisterUseCase implements BaseUseCase<Authentication, RegisterRequest> {
  @override
  Future<Either<Failure, Authentication>> call(RegisterRequest params) async {
    return await sl<Repository>().register(params);
  }
}
