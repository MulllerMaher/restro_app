import 'package:flutter/material.dart';


import 'package:flutter_bloc/flutter_bloc.dart';

import 'package:restro_app/features/home/data/models/food_model.dart';

import 'package:restro_app/features/home/logic/resturant_food_states.dart';

import 'package:restro_app/features/home/logic/resturant_food_cubit.dart';
import 'package:restro_app/features/home/presentation/widgets/resturant_food_screen/resturant_food_card.dart';

class RestaurantFoodsBuilder extends StatelessWidget {
  const RestaurantFoodsBuilder({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<RestaurantFoodsCubit, RestaurantFoodsState>(
      builder: (context, state) {
        if (state is RestaurantFoodsLoading) {
          return const Center(child: CircularProgressIndicator());
        } else if (state is RestaurantFoodsFailure) {
          return Center(child: Text(state.error));
        } else if (state is RestaurantFoodsSuccess) {
          final List<FoodModel> foods = state.foods;
          if (foods.isEmpty) {
            return const Center(child: Text("No foods available."));
          }
          return ListView.builder(
            itemCount: foods.length,
            itemBuilder: (context, index) {
              final food = foods[index];
              return RestaurantFoodCard(food: food);
            },
          );
        }
        return const SizedBox.shrink();
      },
    );
  }
}
