  import 'package:restro_app/features/home/data/models/resturant_model.dart';

class RestaurantsStates {}

    class RestaurantsInitial extends RestaurantsStates {}
    class RestaurantsLoading extends RestaurantsStates {}
    class RestaurantsSuccess extends RestaurantsStates {
      final List<RestaurantModel> restaurants;
      RestaurantsSuccess(this.restaurants);
    } 
    class RestaurantsFailure extends RestaurantsStates {
      final String error;
      RestaurantsFailure(this.error);
    }