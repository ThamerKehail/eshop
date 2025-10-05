import 'package:dio/dio.dart';
import 'package:eshop/app/app_prefs.dart';
import 'package:eshop/data/data_source/remote_data_source.dart';
import 'package:eshop/data/network/app_api.dart';
import 'package:eshop/data/network/dio_factory.dart';
import 'package:eshop/data/repository/repository_imp.dart';
import 'package:eshop/domain/repository/repository.dart';
import 'package:eshop/domain/usecase/login_usecase.dart';
import 'package:eshop/presentation/login/bloc/cubit/login_cubit.dart';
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

  // Register Cubits
  sl.registerFactory<LoginCubit>(() => LoginCubit(sl()));
}
