import 'package:dio/dio.dart';
import 'package:eshop/app/app_prefs.dart';
import 'package:eshop/app/constansts.dart';
import 'package:flutter/foundation.dart';

class DioFactory {
  final AppPrefs _appPrefs;
  DioFactory(this._appPrefs);
  Future<Dio> getDio() async {
    String? language = await _appPrefs.getAppLanguage();
    String? token = await _appPrefs.getUserToken();

    Dio dio = Dio();
    dio.options = BaseOptions(
      baseUrl: Constants.baseUrl,
      receiveTimeout: const Duration(seconds: 60),
      connectTimeout: const Duration(seconds: 60),
      headers: {
        'Content-Type': 'application/json',
        'Accept': 'application/json',
        'Access-Control-Allow-Origin': '*',
        'default-language': language,
        'Authorization': token != null ? 'Bearer $token' : '',
      },
    );
    if (!kReleaseMode) {
      debugPrint("Debug Mode");
      // Add logging interceptor
      dio.interceptors.add(
        LogInterceptor(
          request: true,
          requestBody: true,
          responseBody: true,
          responseHeader: true,
          error: true,
          logPrint: (obj) {
            debugPrint(obj.toString());
          },
        ),
      );
    }
    return dio;
  }
}
