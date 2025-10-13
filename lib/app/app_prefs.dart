import 'dart:convert';
import 'package:eshop/app/constansts.dart';
import 'package:eshop/domain/models/product.dart';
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

  // Wishlist methods - now handling Product objects
  Future<List<Product>> getWishlistProducts() async {
    try {
      final wishlistJsonList =
          _sharedPreferences.getStringList(Constants.wishlist) ?? [];
      return wishlistJsonList.map((jsonString) {
        final jsonData = jsonDecode(jsonString);
        return Product.fromJson(jsonData);
      }).toList();
    } catch (e) {
      // If there's an error parsing, return empty list and clear corrupted data
      await clearWishlist();
      return [];
    }
  }

  Future<List<String>> getWishlistItems() async {
    final products = await getWishlistProducts();
    return products.map((product) => product.id).toList();
  }

  Future<void> addToWishlist(Product product) async {
    try {
      List<Product> wishlist = await getWishlistProducts();

      // Check if product is already in wishlist
      if (!wishlist.any((p) => p.id == product.id)) {
        wishlist.add(product);
        await _saveWishlistProducts(wishlist);
      }
    } catch (e) {
      // Handle error gracefully
      print('Error adding to wishlist: $e');
    }
  }

  Future<void> removeFromWishlist(String productId) async {
    try {
      List<Product> wishlist = await getWishlistProducts();
      wishlist.removeWhere((product) => product.id == productId);
      await _saveWishlistProducts(wishlist);
    } catch (e) {
      // Handle error gracefully
      print('Error removing from wishlist: $e');
    }
  }

  Future<bool> isInWishlist(String productId) async {
    try {
      List<Product> wishlist = await getWishlistProducts();
      return wishlist.any((product) => product.id == productId);
    } catch (e) {
      return false;
    }
  }

  Future<void> clearWishlist() async {
    await _sharedPreferences.remove(Constants.wishlist);
  }

  // Private helper method to save products as JSON strings
  Future<void> _saveWishlistProducts(List<Product> products) async {
    final jsonStringList = products.map((product) {
      return jsonEncode(product.toJson());
    }).toList();
    await _sharedPreferences.setStringList(Constants.wishlist, jsonStringList);
  }
}
