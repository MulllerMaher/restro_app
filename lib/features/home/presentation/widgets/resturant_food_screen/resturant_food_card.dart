import 'package:flutter/material.dart';
import 'package:restro_app/features/home/data/models/food_model.dart';

class RestaurantFoodCard extends StatelessWidget {
  final FoodModel food;

  const RestaurantFoodCard({super.key, required this.food});

  @override
  Widget build(BuildContext context) {
    return Card(
      margin: const EdgeInsets.all(12),
      child: ListTile(
        leading: ClipRRect(
          borderRadius: BorderRadius.circular(8),
          child: Image.network(
            food.imageUrl,
            width: 60,
            height: 60,
            fit: BoxFit.cover,
          ),
        ),
        title: Text(
          food.title,
          style: const TextStyle(fontWeight: FontWeight.bold),
        ),
        subtitle: Text(food.description),
        trailing: Text(
          "\$${food.price}",
          style: const TextStyle(
            fontWeight: FontWeight.bold,
            color: Colors.green,
          ),
        ),
      ),
    );
  }
}