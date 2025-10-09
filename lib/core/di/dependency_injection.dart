import 'package:dio/dio.dart';
import 'package:get_it/get_it.dart';
import 'package:new_project/core/networking/api_service.dart';
import 'package:new_project/core/networking/dio_factory.dart';
import 'package:new_project/features/authentication/login/cubit/login_cubit.dart';
import 'package:new_project/features/authentication/login/data/repos/login_repo.dart';
import 'package:new_project/features/authentication/signup/cubit/signup_cubit.dart';
import 'package:new_project/features/authentication/signup/data/repo/signup_repo.dart';

final getIt = GetIt.instance;

Future<void> setupGetIt() async {
  Dio dio = await DioFactory.getDio();
  getIt.registerLazySingleton<ApiService>(() => ApiService(dio));

  getIt.registerLazySingleton<LoginRepo>(() => LoginRepo(getIt()));
  getIt.registerLazySingleton<LoginCubit>(() => LoginCubit(getIt()));
  getIt.registerLazySingleton<SignupRepo>(() => SignupRepo(getIt()));
  getIt.registerLazySingleton<SignupCubit>(() => SignupCubit(getIt()));
}
