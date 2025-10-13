import 'package:eshop/data/response/user_profile_response.dart';
import 'package:eshop/domain/models/user_profile.dart';
import 'package:eshop/presentation/resources/strings_manager.dart';

extension UserProfileResponseMapper on UserProfileResponse {
  UserProfile toDomain() {
    return UserProfile(
      id: data?.id ?? StringsManager.empty,
      name: data?.name ?? StringsManager.empty,
      email: data?.email ?? StringsManager.empty,
      date: data?.date != null
          ? DateTime.tryParse(data!.date!) ?? DateTime.now()
          : DateTime.now(),
    );
  }
}
