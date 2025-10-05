import 'package:dio/dio.dart';
import 'package:eshop/app/constansts.dart';
import 'package:eshop/data/requests/login_request.dart';
import 'package:eshop/data/response/authentication_response.dart';
import 'package:retrofit/retrofit.dart';
part 'app_api.g.dart'; 
@RestApi(baseUrl: Constants.baseUrl)
abstract class AppServicesClient {
    factory AppServicesClient(Dio dio, {String baseUrl}) = _AppServicesClient;
    @POST('users/login')
    Future<AuthenticationResponse> login(@Body() LoginRequest body);
}