import 'package:restro_app/features/home/data/models/food_model.dart';

abstract class RestaurantFoodsState {}

class RestaurantFoodsInitial extends RestaurantFoodsState {}

class RestaurantFoodsLoading extends RestaurantFoodsState {}

class RestaurantFoodsSuccess extends RestaurantFoodsState {
  final List<FoodModel> foods;
  RestaurantFoodsSuccess(this.foods);
}

class RestaurantFoodsFailure extends RestaurantFoodsState {
  final String error;
  RestaurantFoodsFailure(this.error);
}
