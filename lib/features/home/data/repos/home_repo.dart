import 'package:dartz/dartz.dart';
import 'package:restro_app/features/home/data/models/food_category_model.dart';
import 'package:restro_app/features/home/data/models/food_model.dart';
import 'package:restro_app/features/home/data/models/resturant_model.dart';

abstract class HomeRepo {
  Future<Either<String, List<CategoryModel>>> getCategories();
  Future<Either<String, List<RestaurantModel>>> getRestaurants();
   Future<Either<String, List<FoodModel>>> getRestaurantFoods(String restaurantId);
}
