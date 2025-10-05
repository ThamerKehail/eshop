import 'package:dartz/dartz.dart';
import 'package:eshop/data/data_source/remote_data_source.dart';
import 'package:eshop/data/mapper.dart/authentication_mapper.dart';
import 'package:eshop/data/network/error_handler.dart';
import 'package:eshop/data/network/failure.dart';
import 'package:eshop/data/requests/login_request.dart';
import 'package:eshop/domain/models/authentication.dart';
import 'package:eshop/domain/repository/repository.dart';

class RepositoryImpl implements Repository {
  final RemoteDataSource remoteDataSource;

  RepositoryImpl(this.remoteDataSource);

  @override
  Future<Either<Failure, Authentication>> login(LoginRequest loginRequest) async {
    try {
      final response = await remoteDataSource.login(loginRequest);
      return Right(response.toDomain());
    } catch (error) {
      return Left(ErrorHandler.handle(error).failure);
    }
  }
}
