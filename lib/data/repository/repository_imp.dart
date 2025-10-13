import 'package:dartz/dartz.dart';
import 'package:eshop/data/data_source/remote_data_source.dart';
import 'package:eshop/data/mapper/authentication_mapper.dart';
import 'package:eshop/data/mapper/category_mapper.dart';
import 'package:eshop/data/mapper/product_mapper.dart';
import 'package:eshop/data/mapper/flash_sale_mapper.dart';
import 'package:eshop/data/mapper/cart_mapper.dart';
import 'package:eshop/data/mapper/order_mapper.dart';
import 'package:eshop/data/mapper/my_orders_mapper.dart';
import 'package:eshop/data/mapper/user_profile_mapper.dart';
import 'package:eshop/data/network/error_handler.dart';
import 'package:eshop/data/network/failure.dart';
import 'package:eshop/data/requests/login_request.dart';
import 'package:eshop/data/requests/register_request.dart';
import 'package:eshop/data/requests/cart_request.dart';
import 'package:eshop/data/requests/update_cart_request.dart';
import 'package:eshop/data/requests/remove_cart_request.dart';
import 'package:eshop/data/requests/order_request.dart';
import 'package:eshop/data/requests/update_profile_request.dart';
import 'package:eshop/domain/models/authentication.dart';
import 'package:eshop/domain/models/category.dart';
import 'package:eshop/domain/models/product.dart';
import 'package:eshop/domain/models/flash_sale.dart';
import 'package:eshop/domain/models/cart.dart';
import 'package:eshop/domain/models/order.dart';
import 'package:eshop/domain/models/my_orders.dart';
import 'package:eshop/domain/models/user_profile.dart';
import 'package:eshop/domain/repository/repository.dart';

class RepositoryImpl implements Repository {
  final RemoteDataSource remoteDataSource;

  RepositoryImpl(this.remoteDataSource);

  @override
  Future<Either<Failure, Authentication>> login(
    LoginRequest loginRequest,
  ) async {
    try {
      final response = await remoteDataSource.login(loginRequest);
      return Right(response.toDomain());
    } catch (error) {
      return Left(ErrorHandler.handle(error).failure);
    }
  }

  @override
  Future<Either<Failure, Authentication>> register(
    RegisterRequest registerRequest,
  ) async {
    try {
      final response = await remoteDataSource.register(registerRequest);
      return Right(response.toDomain());
    } catch (error) {
      return Left(ErrorHandler.handle(error).failure);
    }
  }

  @override
  Future<Either<Failure, List<Category>>> getCategories() async {
    try {
      final response = await remoteDataSource.getCategories();
      return Right(response.map((e) => e.toDomain()).toList());
    } catch (error) {
      return Left(ErrorHandler.handle(error).failure);
    }
  }

  @override
  Future<Either<Failure, List<Product>>> getTopProducts() async {
    try {
      final response = await remoteDataSource.getTopProducts();
      return Right(response.map((e) => e.toDomain()).toList());
    } catch (error) {
      return Left(ErrorHandler.handle(error).failure);
    }
  }

  @override
  Future<Either<Failure, List<Product>>> getNewProducts() async {
    try {
      final response = await remoteDataSource.getNewProducts();
      return Right(response.map((e) => e.toDomain()).toList());
    } catch (error) {
      return Left(ErrorHandler.handle(error).failure);
    }
  }

  @override
  Future<Either<Failure, FlashSale>> getFlashSaleProducts() async {
    try {
      final response = await remoteDataSource.getFlashSaleProducts();
      return Right(FlashSaleMapper.toDomain(response));
    } catch (error) {
      return Left(ErrorHandler.handle(error).failure);
    }
  }

  @override
  Future<Either<Failure, AddToCartResult>> addToCart(
    String productId,
    int quantity,
  ) async {
    try {
      final request = AddToCartRequest(
        productId: productId,
        quantity: quantity.toString(),
      );
      final response = await remoteDataSource.addToCart(request);
      return Right(response.toDomain());
    } catch (error) {
      return Left(ErrorHandler.handle(error).failure);
    }
  }

  @override
  Future<Either<Failure, AddToCartResult>> updateCart(
    String productId,
    int quantity,
  ) async {
    try {
      final request = UpdateCartRequest(
        productId: productId,
        quantity: quantity.toString(),
      );
      final response = await remoteDataSource.updateCart(request);
      return Right(response.toDomain());
    } catch (error) {
      return Left(ErrorHandler.handle(error).failure);
    }
  }

  @override
  Future<Either<Failure, CartDomain>> getCart() async {
    try {
      final response = await remoteDataSource.getCart();
      return Right(response.toDomain());
    } catch (error) {
      return Left(ErrorHandler.handle(error).failure);
    }
  }

  @override
  Future<Either<Failure, AddToCartResult>> removeFromCart(
    String productId,
  ) async {
    try {
      final request = RemoveFromCartRequest(productId: productId);
      final response = await remoteDataSource.removeFromCart(request);
      return Right(response.toDomain());
    } catch (error) {
      return Left(ErrorHandler.handle(error).failure);
    }
  }

  @override
  Future<Either<Failure, CreateOrderDomain>> createOrder(
    OrderRequest orderRequest,
  ) async {
    try {
      final response = await remoteDataSource.createOrder(orderRequest);
      return Right(response.toDomain());
    } catch (error) {
      return Left(ErrorHandler.handle(error).failure);
    }
  }

  @override
  Future<Either<Failure, MyOrdersDomain>> getMyOrders() async {
    try {
      final response = await remoteDataSource.getMyOrders();
      return Right(response.toDomain());
    } catch (error) {
      return Left(ErrorHandler.handle(error).failure);
    }
  }

  @override
  Future<Either<Failure, UserProfile>> getUserProfile() async {
    try {
      final response = await remoteDataSource.getUserProfile();
      return Right(response.toDomain());
    } catch (error) {
      return Left(ErrorHandler.handle(error).failure);
    }
  }

  @override
  Future<Either<Failure, UserProfile>> updateUserProfile(
    String id,
    UpdateProfileRequest updateProfileRequest,
  ) async {
    try {
      final response = await remoteDataSource.updateUserProfile(
        id,
        updateProfileRequest,
      );
      return Right(response.toDomain());
    } catch (error) {
      return Left(ErrorHandler.handle(error).failure);
    }
  }
}
