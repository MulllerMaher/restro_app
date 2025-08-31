import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:restro_app/features/home/data/repos/home_repo.dart';
import 'package:restro_app/features/home/logic/restaurants_states.dart';

class RestaurantsCubit extends Cubit<RestaurantsStates> {
  final HomeRepo homeRepo;
  RestaurantsCubit(this.homeRepo) : super(RestaurantsInitial());

  Future<void> fetchRestaurants() async {
    emit(RestaurantsLoading());
    final result = await homeRepo.getRestaurants();
    result.fold(
      (error) => emit(RestaurantsFailure(error)),
      (restaurants) => emit(RestaurantsSuccess(restaurants)),
    );
  }
}
