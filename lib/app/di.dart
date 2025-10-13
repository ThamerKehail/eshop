import 'package:dio/dio.dart';
import 'package:eshop/app/app_prefs.dart';
import 'package:eshop/data/data_source/remote_data_source.dart';
import 'package:eshop/data/network/app_api.dart';
import 'package:eshop/data/network/dio_factory.dart';
import 'package:eshop/data/repository/repository_imp.dart';
import 'package:eshop/domain/repository/repository.dart';
import 'package:eshop/domain/usecase/category_usecase.dart';
import 'package:eshop/domain/usecase/login_usecase.dart';
import 'package:eshop/domain/usecase/register_usecase.dart';
import 'package:eshop/domain/usecase/top_products_usecase.dart';
import 'package:eshop/domain/usecase/new_products_usecase.dart';
import 'package:eshop/domain/usecase/flash_sale_products_usecase.dart';
import 'package:eshop/domain/usecase/add_to_cart_usecase.dart';
import 'package:eshop/domain/usecase/update_cart_usecase.dart';
import 'package:eshop/domain/usecase/get_cart_usecase.dart';
import 'package:eshop/domain/usecase/remove_from_cart_usecase.dart';
import 'package:eshop/domain/usecase/get_my_orders_usecase.dart';
import 'package:eshop/domain/usecase/create_order_usecase.dart';
import 'package:eshop/domain/usecase/get_user_profile_usecase.dart';
import 'package:eshop/domain/usecase/update_user_profile_usecase.dart';
import 'package:eshop/presentation/category/cubit/category_cubit.dart';
import 'package:eshop/presentation/home/cubit/home_cubit.dart';
import 'package:eshop/presentation/login/bloc/cubit/login_cubit.dart';
import 'package:eshop/presentation/products/cubit/products_cubit.dart';
import 'package:eshop/presentation/register/bloc/cubit/register_cubit.dart';
import 'package:eshop/presentation/common/cubit/wishlist_cubit.dart';
import 'package:eshop/presentation/common/cubit/cart_cubit.dart';
import 'package:eshop/presentation/orders/cubit/my_orders_cubit.dart';
import 'package:eshop/presentation/checkout/cubit/checkout_cubit.dart';
import 'package:eshop/presentation/profile/cubit/profile_cubit.dart';
import 'package:get_it/get_it.dart';
import 'package:shared_preferences/shared_preferences.dart';

final sl = GetIt.instance;
Future<void> setup() async {
  // Register your dependencies here
  //app prefs
  final sharedPreferences = await SharedPreferences.getInstance();
  sl.registerLazySingleton(() => sharedPreferences);

  sl.registerLazySingleton(() => AppPrefs(sharedPreferences));
  //dio
  sl.registerLazySingleton<DioFactory>(() => DioFactory(sl<AppPrefs>()));
  Dio dio = await sl<DioFactory>().getDio();

  sl.registerLazySingleton<AppServicesClient>(() => AppServicesClient(dio));
  sl.registerLazySingleton<RemoteDataSource>(() => RemoteDataSourceImpl(sl()));
  sl.registerLazySingleton<Repository>(() => RepositoryImpl(sl()));
  sl.registerLazySingleton<LoginUseCase>(() => LoginUseCase(sl()));
  sl.registerLazySingleton<RegisterUseCase>(() => RegisterUseCase());
  sl.registerLazySingleton<CategoryUsecase>(() => CategoryUsecase());
  sl.registerLazySingleton<TopProductsUsecase>(() => TopProductsUsecase(sl()));
  sl.registerLazySingleton<NewProductsUsecase>(() => NewProductsUsecase(sl()));
  sl.registerLazySingleton<FlashSaleProductsUsecase>(
    () => FlashSaleProductsUsecase(sl()),
  );
  sl.registerLazySingleton<AddToCartUseCase>(() => AddToCartUseCase(sl()));
  sl.registerLazySingleton<UpdateCartUseCase>(() => UpdateCartUseCase(sl()));
  sl.registerLazySingleton<GetCartUseCase>(() => GetCartUseCase(sl()));
  sl.registerLazySingleton<RemoveFromCartUseCase>(
    () => RemoveFromCartUseCase(sl()),
  );
  sl.registerLazySingleton<GetMyOrdersUseCase>(() => GetMyOrdersUseCase(sl()));
  sl.registerLazySingleton<CreateOrderUseCase>(() => CreateOrderUseCase(sl()));
  sl.registerLazySingleton<GetUserProfileUseCase>(
    () => GetUserProfileUseCase(sl()),
  );
  sl.registerLazySingleton<UpdateUserProfileUseCase>(
    () => UpdateUserProfileUseCase(sl()),
  );

  // Register Cubits
  sl.registerFactory<LoginCubit>(() => LoginCubit(sl(), sl()));
  sl.registerFactory<RegisterCubit>(() => RegisterCubit(sl()));
  sl.registerFactory<HomeCubit>(() => HomeCubit());
  sl.registerFactory<CategoryCubit>(() => CategoryCubit(sl()));
  sl.registerFactory<ProductsCubit>(() => ProductsCubit(sl(), sl(), sl()));
  sl.registerLazySingleton<WishlistCubit>(() => WishlistCubit(sl()));
  sl.registerFactory<CartCubit>(() => CartCubit(sl(), sl(), sl(), sl()));
  sl.registerFactory<MyOrdersCubit>(() => MyOrdersCubit(sl()));
  sl.registerFactory<CheckoutCubit>(() => CheckoutCubit(sl()));
  sl.registerFactory<ProfileCubit>(() => ProfileCubit(sl(), sl()));
}
