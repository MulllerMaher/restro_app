import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:restro_app/features/home/logic/categories_cubit.dart';
import 'package:restro_app/features/home/logic/categories_states.dart';
import 'package:restro_app/features/home/presentation/widgets/food_category.dart';

class FoodCategoryListViewBuilder extends StatelessWidget {
  const FoodCategoryListViewBuilder({super.key});

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      height: 82.h,
      child: BlocBuilder<CategoriesCubit, CategoryState>(
        builder: (context, state) {
          if (state is CategoriesLoading) {
            return const Center(child: CircularProgressIndicator());
          } else if (state is CategoriesSuccess) {
            return ListView.builder(
              scrollDirection: Axis.horizontal,
              itemCount: state.categories.length,
              itemBuilder: (context, index) {
                final category = state.categories[index];
                return Padding(
                  padding: const EdgeInsets.only(right: 15),
                  child: FoodCategory(
                    title: category.title,
                    imageUrl: category.image,
                  ),
                );
              },
            );
          } else if (state is CategoriesFailure) {
            return Center(child: Text("Error: ${state.error}"));
          } else {
            return const SizedBox.shrink();
          }
        },
      ),
    );
  }
}
