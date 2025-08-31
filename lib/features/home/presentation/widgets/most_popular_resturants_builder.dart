import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:restro_app/core/helper/extentions.dart';
import 'package:restro_app/core/routing/routes.dart';
import 'package:restro_app/features/home/logic/restaurants_cubit.dart';
import 'package:restro_app/features/home/logic/restaurants_states.dart';
import 'package:restro_app/features/home/presentation/widgets/resturant_card.dart';

class MostPopularResturantsBuilder extends StatelessWidget {
  const MostPopularResturantsBuilder({super.key});

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      height: 195.h,
      child: BlocBuilder<RestaurantsCubit, RestaurantsStates>(
        builder: (context, state) {
          if (state is RestaurantsLoading) {
            return const Center(child: CircularProgressIndicator());
          } else if (state is RestaurantsSuccess) {
            final restaurants = state.restaurants;
            return ListView.builder(
              scrollDirection: Axis.horizontal,
              itemCount: restaurants.length,
              itemBuilder: (BuildContext context, int index) {
                final rest = restaurants[index];
                return Padding(
                  padding: const EdgeInsets.only(right: 12),
                  child: InkWell(

                    onTap: () {
                      context.PushNamed(Routes.restaurantFoods, arg: {
                        'restaurantId': rest.id,
                        'restaurantName': rest.title,
                        
                      });
                      print('Tapped on restaurant: ${rest.title}');
                    
                    },
                    child: ResturantCard(restaurant: rest)),
                );
              },
            );
          } else if (state is RestaurantsFailure) {
            return Center(child: Text(state.error));
          }
          return Container();
        },
      ),
    );
  }
}
