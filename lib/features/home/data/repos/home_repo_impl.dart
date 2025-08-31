import 'package:dartz/dartz.dart';
import 'package:dio/dio.dart';
import 'package:restro_app/core/networking/api_service.dart';
import 'package:restro_app/features/home/data/models/food_category_model.dart';
import 'package:restro_app/features/home/data/models/food_model.dart';
import 'package:restro_app/features/home/data/models/resturant_model.dart';
import 'package:restro_app/features/home/data/repos/home_repo.dart';

class HomeRepoImplement implements HomeRepo {
  final ApiService apiService;

  HomeRepoImplement(this.apiService);

  @override
  Future<Either<String, List<CategoryModel>>> getCategories() async {
    try {
      final response = await apiService.getCategoriesRequest();
      final List data = response['categories'];

      final categories = data.map((e) => CategoryModel.fromJson(e)).toList();
      return Right(categories);
    } catch (e) {
      return Left("Failed to load categories: $e");
    }
  }

  @override
  Future<Either<String, List<RestaurantModel>>> getRestaurants() async {
    try {
      final response = await apiService.getAllRestaurantsRequest();
      final List data = response['restaurants'];
      final restaurants = data.map((e) => RestaurantModel.fromJson(e)).toList();
      return Right(restaurants);
    } catch (e) {
      return Left("Failed to load restaurants: $e");
    }
  }

  Future<Either<String, List<FoodModel>>> getRestaurantFoods(
    String restaurantId,
  ) async {
    try {
      final response = await apiService.getRestaurantFoodsRequest(restaurantId);
      if (response['foods'] == null) {
        return const Right([]);
      }
      final List data = response['foods'];
      final foods = data.map((e) => FoodModel.fromJson(e)).toList();
      return Right(foods);
    } on DioException catch (e) {
      if (e.response?.statusCode == 404) {
        // ✅ حالة مطعم مفيهوش أكل
        return const Right([]);
      }
      return Left("Failed to load foods: ${e.message}");
    } catch (e) {
      return Left("Unexpected error: $e");
    }
  }
}
