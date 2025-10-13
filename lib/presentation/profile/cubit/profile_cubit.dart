import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:eshop/domain/models/user_profile.dart';
import 'package:eshop/domain/usecase/get_user_profile_usecase.dart';
import 'package:eshop/domain/usecase/update_user_profile_usecase.dart';
import 'package:eshop/domain/usecase/base_usecase.dart';
import 'package:eshop/data/requests/update_profile_request.dart';

part 'profile_state.dart';

class ProfileCubit extends Cubit<ProfileState> {
  final GetUserProfileUseCase getUserProfileUseCase;
  final UpdateUserProfileUseCase updateUserProfileUseCase;

  ProfileCubit(this.getUserProfileUseCase, this.updateUserProfileUseCase)
    : super(ProfileInitial());

  Future<void> getUserProfile() async {
    emit(ProfileLoading());

    final result = await getUserProfileUseCase.call(const NoParams());
    result.fold(
      (failure) => emit(ProfileError(failure.message)),
      (userProfile) => emit(ProfileLoaded(userProfile)),
    );
  }

  Future<void> updateUserProfile(String id, String name, String email) async {
    emit(ProfileLoading());
    final updateRequest = UpdateProfileRequest(name: name, email: email);
    final params = UpdateProfileParams(
      id: id,
      updateProfileRequest: updateRequest,
    );

    final result = await updateUserProfileUseCase(params);
    result.fold(
      (failure) => emit(ProfileError(failure.message)),
      (userProfile) => emit(ProfileLoaded(userProfile)),
    );
  }
}
