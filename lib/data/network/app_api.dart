import 'package:dio/dio.dart';
import 'package:eshop/app/constansts.dart';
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
import 'package:retrofit/retrofit.dart';
part 'app_api.g.dart';

@RestApi(baseUrl: Constants.baseUrl)
abstract class AppServicesClient {
  factory AppServicesClient(Dio dio, {String baseUrl}) = _AppServicesClient;
  @POST('users/login')
  Future<AuthenticationResponse> login(@Body() LoginRequest body);
  @POST('users/register')
  Future<AuthenticationResponse> register(@Body() RegisterRequest body);

  @GET('categories')
  Future<List<CategoryResponse>> getCategories();

  @GET('products/top')
  Future<List<ProductResponse>> getTopProducts();

  @GET('products/new')
  Future<List<ProductResponse>> getNewProducts();

  @GET('products/flash-sale')
  Future<FlashSaleResponse> getFlashSaleProducts();

  @POST('cart/add')
  Future<CartResponse> addToCart(@Body() AddToCartRequest body);

  @PUT('cart/update')
  Future<CartResponse> updateCart(@Body() UpdateCartRequest body);

  @GET('cart')
  Future<GetCartResponse> getCart();

  @DELETE('cart/remove')
  Future<CartResponse> removeFromCart(@Body() RemoveFromCartRequest body);

  @POST('orders/create')
  Future<OrderResponse> createOrder(@Body() OrderRequest body);

  @GET('orders/my-orders')
  Future<MyOrdersResponse> getMyOrders();

  @GET('users/profile')
  Future<UserProfileResponse> getUserProfile();

  @PUT('users/{id}')
  Future<UserProfileResponse> updateUserProfile(
    @Path('id') String id,
    @Body() UpdateProfileRequest body,
  );
}
