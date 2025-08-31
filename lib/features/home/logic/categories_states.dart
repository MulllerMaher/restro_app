import 'package:restro_app/features/home/data/models/food_category_model.dart';

abstract class CategoryState {}

class CategoryInitialState extends CategoryState {}

class CategoriesLoading extends CategoryState {}

class CategoriesSuccess extends CategoryState {
  final List<CategoryModel> categories;
  CategoriesSuccess(this.categories);
}

class CategoriesFailure extends CategoryState {
  final String error;
  CategoriesFailure(this.error);
}
