import 'package:dartz/dartz.dart';
import 'package:eshop/data/network/failure.dart';
import 'package:eshop/data/requests/login_request.dart';
import 'package:eshop/domain/models/authentication.dart';
import 'package:eshop/domain/repository/repository.dart';
import 'package:eshop/domain/usecase/base_usecase.dart';

class LoginUseCase implements BaseUseCase<Authentication, LoginRequest> {
  final Repository _repository;

  LoginUseCase(this._repository);

  @override
  Future<Either<Failure, Authentication>> call(LoginRequest params) async {
    return await _repository.login(params);
  }
}
