import 'package:flutter/material.dart';

import 'package:flutter_screenutil/flutter_screenutil.dart';

import 'package:restro_app/features/home/presentation/widgets/custom_bottom_nav_bar.dart';
import 'package:restro_app/features/home/presentation/widgets/custom_search_for_food.dart';
import 'package:restro_app/features/home/presentation/widgets/food_category_list_view_builder.dart';
import 'package:restro_app/features/home/presentation/widgets/most_popular_resturants_builder.dart';
import 'package:restro_app/features/home/presentation/widgets/most_popular_see_more.dart';

class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      bottomNavigationBar: CustomBottomNav(),
      body: SingleChildScrollView(
        child: SafeArea(
          child: Padding(
            padding: EdgeInsets.symmetric(horizontal: 12.w),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Image.asset('assets/images/onboarding_culinary_hunter.png'),
                SizedBox(height: 20.h),
                CustomSearchForFood(),

                Image.asset(
                  'assets/images/restdeals.png',
                  height: 156,
                  width: 390,
                ),
                SizedBox(height: 10.h),

                const FoodCategoryListViewBuilder(),

                SizedBox(height: 25.h),
                MostPopularSeeMore(),
                SizedBox(height: 20.h),
                MostPopularResturantsBuilder(),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
