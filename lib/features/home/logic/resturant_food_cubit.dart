import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:restro_app/features/home/data/repos/home_repo.dart';
import 'package:restro_app/features/home/logic/resturant_food_states.dart';


class RestaurantFoodsCubit extends Cubit<RestaurantFoodsState> {
  final HomeRepo repo;

  RestaurantFoodsCubit(this.repo) : super(RestaurantFoodsInitial());

  Future<void> fetchRestaurantFoods(String restaurantId) async {
    emit(RestaurantFoodsLoading());
    final result = await repo.getRestaurantFoods(restaurantId);
    result.fold(
      (error) => emit(RestaurantFoodsFailure(error)),
      (foods) => emit(RestaurantFoodsSuccess(foods)),
    );
  }
}
