import 'package:dio/dio.dart';
import 'package:get_it/get_it.dart';
import 'package:restro_app/core/networking/api_service.dart';
import 'package:restro_app/features/home/data/repos/home_repo_impl.dart';
import 'package:restro_app/features/home/logic/categories_cubit.dart';
import 'package:restro_app/features/home/logic/restaurants_cubit.dart';
import 'package:restro_app/features/home/logic/resturant_food_cubit.dart';
import 'package:restro_app/features/login/data/repo/login_repo.dart';
import 'package:restro_app/features/login/logic/login_cubit.dart';
import 'package:restro_app/features/sign_up/data/repo/sign_up_repo.dart';
import 'package:restro_app/features/sign_up/logic/sign_up_cubit.dart';

final getIt = GetIt.instance;

void setup() {
  getIt.registerSingleton<ApiService>(ApiService(Dio()));

  //login
  getIt.registerSingleton<LoginRepo>(LoginRepo(getIt<ApiService>()));
  getIt.registerFactory<LoginCubit>(() => LoginCubit(getIt<LoginRepo>()));

  // register
  getIt.registerSingleton<SignUpRepo>(SignUpRepo(getIt<ApiService>()));
  getIt.registerFactory<SignUpCubit>(() => SignUpCubit(getIt<SignUpRepo>()));
  // homecategories
  getIt.registerSingleton<HomeRepoImplement>(
    HomeRepoImplement(getIt<ApiService>()),
  );
  getIt.registerFactory<CategoriesCubit>(
    () => CategoriesCubit(getIt<HomeRepoImplement>()),
  );
  getIt.registerFactory<RestaurantsCubit>(
    () => RestaurantsCubit(getIt<HomeRepoImplement>()),
  );
  // restaurant foods
  getIt.registerFactory<RestaurantFoodsCubit>(
    () => RestaurantFoodsCubit(getIt<HomeRepoImplement>()),
  );
}
