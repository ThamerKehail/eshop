import 'package:dartz/dartz.dart';
import 'package:eshop/data/network/failure.dart';
import 'package:eshop/data/requests/login_request.dart';
import 'package:eshop/data/requests/register_request.dart';
import 'package:eshop/domain/models/authentication.dart';
import 'package:eshop/domain/models/category.dart';
import 'package:eshop/domain/models/product.dart';
import 'package:eshop/domain/models/flash_sale.dart';
import 'package:eshop/domain/models/cart.dart';
import 'package:eshop/domain/models/order.dart';
import 'package:eshop/domain/models/my_orders.dart';
import 'package:eshop/domain/models/user_profile.dart';
import 'package:eshop/data/requests/order_request.dart';
import 'package:eshop/data/requests/update_profile_request.dart';

abstract class Repository {
  Future<Either<Failure, Authentication>> login(LoginRequest loginRequest);
  Future<Either<Failure, Authentication>> register(
    RegisterRequest registerRequest,
  );
  Future<Either<Failure, List<Category>>> getCategories();
  Future<Either<Failure, List<Product>>> getTopProducts();
  Future<Either<Failure, List<Product>>> getNewProducts();
  Future<Either<Failure, FlashSale>> getFlashSaleProducts();
  Future<Either<Failure, AddToCartResult>> addToCart(
    String productId,
    int quantity,
  );
  Future<Either<Failure, AddToCartResult>> updateCart(
    String productId,
    int quantity,
  );
  Future<Either<Failure, CartDomain>> getCart();
  Future<Either<Failure, AddToCartResult>> removeFromCart(String productId);
  Future<Either<Failure, CreateOrderDomain>> createOrder(
    OrderRequest orderRequest,
  );
  Future<Either<Failure, MyOrdersDomain>> getMyOrders();
  Future<Either<Failure, UserProfile>> getUserProfile();
  Future<Either<Failure, UserProfile>> updateUserProfile(
    String id,
    UpdateProfileRequest updateProfileRequest,
  );
}
