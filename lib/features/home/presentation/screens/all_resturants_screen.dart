import 'package:flutter/material.dart';

import 'package:restro_app/features/home/presentation/widgets/all_returants_screen/all_resturants_builder.dart';
class AllRestaurantsScreen extends StatelessWidget {
  const AllRestaurantsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("All Restaurants")),
      body: const AllRestaurantsBuilder(),
    );
  }
}