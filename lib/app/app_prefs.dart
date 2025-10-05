import 'package:eshop/app/constansts.dart';
import 'package:shared_preferences/shared_preferences.dart';

class AppPrefs {
  final SharedPreferences _sharedPreferences;
  AppPrefs(this._sharedPreferences);
  Future<String> getAppLanguage() async {
    String? language = _sharedPreferences.getString(Constants.language);
    if (language != null && language.isNotEmpty) {
      return language;
    } else {
      return "en";
    }
  } 

  Future<void> setAppLanguage(String language) async {
    await _sharedPreferences.setString(Constants.language, language);
  }

  Future<void> clear() async {
    await _sharedPreferences.clear();
  }
  Future<void> setUserLoggedIn() async {
    await _sharedPreferences.setBool("is_logged_in", true);
  }

  Future<void> setUserLoggedOut() async {
    await _sharedPreferences.setBool("is_logged_in", false);
  } 
  Future<bool> isUserLoggedIn() async {
    return _sharedPreferences.getBool("is_logged_in") ?? false;
  }
  Future<void> setUserToken(String token) async {
    await _sharedPreferences.setString(Constants.token, token);
  }
  Future<String?> getUserToken() async {
    return _sharedPreferences.getString(Constants.token);
  }
}