import 'package:flutter/material.dart';
import 'package:restro_app/features/home/presentation/widgets/resturant_food_screen/resturant-food_builder.dart';

class RestaurantFoodsScreen extends StatelessWidget {
  final String restaurantId;
  final String restaurantName;

  const RestaurantFoodsScreen({
    super.key,
    required this.restaurantId,
    required this.restaurantName,
  });

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text(restaurantName)),
      body: const RestaurantFoodsBuilder(),
    );
  }
}