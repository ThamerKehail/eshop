import 'package:dartz/dartz.dart';
import 'package:eshop/data/network/failure.dart';
import 'package:eshop/domain/models/user_profile.dart';
import 'package:eshop/domain/repository/repository.dart';
import 'package:eshop/domain/usecase/base_usecase.dart';
import 'package:eshop/data/requests/update_profile_request.dart';

class UpdateProfileParams {
  final String id;
  final UpdateProfileRequest updateProfileRequest;

  UpdateProfileParams({required this.id, required this.updateProfileRequest});
}

class UpdateUserProfileUseCase
    implements BaseUseCase<UserProfile, UpdateProfileParams> {
  final Repository repository;

  UpdateUserProfileUseCase(this.repository);

  @override
  Future<Either<Failure, UserProfile>> call(UpdateProfileParams params) async {
    return await repository.updateUserProfile(
      params.id,
      params.updateProfileRequest,
    );
  }
}
