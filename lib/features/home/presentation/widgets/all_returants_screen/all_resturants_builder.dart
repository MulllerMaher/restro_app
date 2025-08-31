import 'package:flutter/material.dart';

import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:restro_app/core/helper/extentions.dart';
import 'package:restro_app/core/routing/routes.dart';
import 'package:restro_app/features/home/data/models/resturant_model.dart';
import 'package:restro_app/features/home/logic/restaurants_cubit.dart';
import 'package:restro_app/features/home/logic/restaurants_states.dart';
import 'package:restro_app/features/home/presentation/widgets/all_returants_screen/all_resturtants_card.dart';

class AllRestaurantsBuilder extends StatelessWidget {
  const AllRestaurantsBuilder({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<RestaurantsCubit, RestaurantsStates>(
      builder: (context, state) {
        if (state is RestaurantsLoading) {
          return const Center(child: CircularProgressIndicator());
        } else if (state is RestaurantsFailure) {
          return Center(child: Text(state.error));
        } else if (state is RestaurantsSuccess) {
          final List<RestaurantModel> restaurants = state.restaurants;

          return ListView.builder(
            itemCount: restaurants.length,
            itemBuilder: (context, index) {
              final restaurant = restaurants[index];
              return AllRestaurantsCard(
                restaurant: restaurant,
                onTap: () {
                  context.PushNamed(
                    Routes.restaurantFoods,
                    arg: {
                      'restaurantId': restaurant.id,
                      'restaurantName': restaurant.title,
                    },
                  );
                },
              );
            },
          );
        }
        return const SizedBox.shrink();
      },
    );
  }
}
