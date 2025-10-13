import 'package:eshop/data/network/app_api.dart';
import 'package:eshop/data/requests/login_request.dart';
import 'package:eshop/data/requests/register_request.dart';
import 'package:eshop/data/requests/cart_request.dart';
import 'package:eshop/data/requests/update_cart_request.dart';
import 'package:eshop/data/requests/remove_cart_request.dart';
import 'package:eshop/data/requests/order_request.dart';
import 'package:eshop/data/requests/update_profile_request.dart';
import 'package:eshop/data/response/authentication_response.dart';
import 'package:eshop/data/response/category_response.dart';
import 'package:eshop/data/response/product_response.dart';
import 'package:eshop/data/response/flash_sale_response.dart';
import 'package:eshop/data/response/cart_response.dart';
import 'package:eshop/data/response/get_cart_response.dart';
import 'package:eshop/data/response/order_response.dart';
import 'package:eshop/data/response/my_orders_response.dart';
import 'package:eshop/data/response/user_profile_response.dart';

abstract class RemoteDataSource {
  Future<AuthenticationResponse> login(LoginRequest loginRequest);
  Future<AuthenticationResponse> register(RegisterRequest registerRequest);
  Future<List<CategoryResponse>> getCategories();
  Future<List<ProductResponse>> getTopProducts();
  Future<List<ProductResponse>> getNewProducts();
  Future<FlashSaleResponse> getFlashSaleProducts();
  Future<CartResponse> addToCart(AddToCartRequest addToCartRequest);
  Future<CartResponse> updateCart(UpdateCartRequest updateCartRequest);
  Future<GetCartResponse> getCart();
  Future<CartResponse> removeFromCart(
    RemoveFromCartRequest removeFromCartRequest,
  );
  Future<OrderResponse> createOrder(OrderRequest orderRequest);
  Future<MyOrdersResponse> getMyOrders();
  Future<UserProfileResponse> getUserProfile();
  Future<UserProfileResponse> updateUserProfile(
    String id,
    UpdateProfileRequest updateProfileRequest,
  );
}

class RemoteDataSourceImpl implements RemoteDataSource {
  final AppServicesClient appServiceClient;

  RemoteDataSourceImpl(this.appServiceClient);

  @override
  Future<AuthenticationResponse> login(LoginRequest loginRequest) async {
    return await appServiceClient.login(loginRequest);
  }

  @override
  Future<AuthenticationResponse> register(
    RegisterRequest registerRequest,
  ) async {
    return await appServiceClient.register(registerRequest);
  }

  @override
  Future<List<CategoryResponse>> getCategories() async {
    return await appServiceClient.getCategories();
  }

  @override
  Future<List<ProductResponse>> getTopProducts() async {
    return await appServiceClient.getTopProducts();
  }

  @override
  Future<List<ProductResponse>> getNewProducts() async {
    return await appServiceClient.getNewProducts();
  }

  @override
  Future<FlashSaleResponse> getFlashSaleProducts() async {
    return await appServiceClient.getFlashSaleProducts();
  }

  @override
  Future<CartResponse> addToCart(AddToCartRequest addToCartRequest) async {
    return await appServiceClient.addToCart(addToCartRequest);
  }

  @override
  Future<CartResponse> updateCart(UpdateCartRequest updateCartRequest) async {
    return await appServiceClient.updateCart(updateCartRequest);
  }

  @override
  Future<GetCartResponse> getCart() async {
    return await appServiceClient.getCart();
  }

  @override
  Future<CartResponse> removeFromCart(
    RemoveFromCartRequest removeFromCartRequest,
  ) async {
    return await appServiceClient.removeFromCart(removeFromCartRequest);
  }

  @override
  Future<OrderResponse> createOrder(OrderRequest orderRequest) async {
    return await appServiceClient.createOrder(orderRequest);
  }

  @override
  Future<MyOrdersResponse> getMyOrders() async {
    return await appServiceClient.getMyOrders();
  }

  @override
  Future<UserProfileResponse> getUserProfile() async {
    return await appServiceClient.getUserProfile();
  }

  @override
  Future<UserProfileResponse> updateUserProfile(
    String id,
    UpdateProfileRequest updateProfileRequest,
  ) async {
    return await appServiceClient.updateUserProfile(id, updateProfileRequest);
  }
}
