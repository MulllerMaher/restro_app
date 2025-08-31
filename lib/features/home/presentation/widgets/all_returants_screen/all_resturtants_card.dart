import 'package:flutter/material.dart';
import 'package:flutter/widgets.dart';
import 'package:restro_app/features/home/data/models/resturant_model.dart';

class AllRestaurantsCard extends StatelessWidget {
  final RestaurantModel restaurant;
  final VoidCallback onTap;

  const AllRestaurantsCard({
    super.key,
    required this.restaurant,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: onTap,
      child: Card(
        margin: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(12),
        ),
        elevation: 4,
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            /// Image
            ClipRRect(
              borderRadius: const BorderRadius.vertical(top: Radius.circular(12)),
              child: Image.network(
                restaurant.imageUrl,
                height: 180,
                width: double.infinity,
                fit: BoxFit.cover,
              ),
            ),

            /// Details
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  /// Title
                  Text(
                    restaurant.title,
                    style: const TextStyle(
                      fontSize: 20,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  const SizedBox(height: 4),

                  /// Description
                  Text(
                    restaurant.description,
                    style: const TextStyle(fontSize: 14),
                  ),
                  const SizedBox(height: 8),

                  /// Categories
                  Wrap(
                    spacing: 6,
                    children: restaurant.categories
                        .map(
                          (cat) => Chip(
                            label: Text(cat),
                            backgroundColor: Colors.orange[100],
                          ),
                        )
                        .toList(),
                  ),
                  const SizedBox(height: 8),

                  /// Rating & Working Time
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Row(
                        children: [
                          const Icon(Icons.star, size: 18, color: Colors.amber),
                          const SizedBox(width: 4),
                          Text(restaurant.rating.toString()),
                        ],
                      ),
                      Text("Working: ${restaurant.workingTime}"),
                    ],
                  ),
                  const SizedBox(height: 4),

                  /// Pickup & Delivery
                  Row(
                    children: [
                      if (restaurant.pickUp)
                        const Icon(Icons.store, color: Colors.green),
                      const SizedBox(width: 6),
                      if (restaurant.delivery)
                        const Icon(Icons.delivery_dining, color: Colors.blue),
                    ],
                  ),
                  const SizedBox(height: 8),

                  /// Location & Phone
                  Text("Location: ${restaurant.location}"),
                  Text("Phone: ${restaurant.phone}"),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}