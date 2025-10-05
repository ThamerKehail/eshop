import 'package:eshop/data/network/app_api.dart';
import 'package:eshop/data/requests/login_request.dart';
import 'package:eshop/data/response/authentication_response.dart';

abstract class RemoteDataSource {
  Future<AuthenticationResponse> login(LoginRequest loginRequest);
}

class RemoteDataSourceImpl implements RemoteDataSource {
  final AppServicesClient appServiceClient;

  RemoteDataSourceImpl(this.appServiceClient);

  @override
  Future<AuthenticationResponse> login(LoginRequest loginRequest) async {
    return await appServiceClient.login(loginRequest);
  }
}