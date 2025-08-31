import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:restro_app/features/home/data/repos/home_repo.dart';
import 'package:restro_app/features/home/logic/categories_states.dart';

class CategoriesCubit extends Cubit<CategoryState> {
  final HomeRepo homeRepo;

  CategoriesCubit(this.homeRepo) : super(CategoryInitialState());

  Future<void> fetchCategories() async {
    emit(CategoriesLoading());
    final result = await homeRepo.getCategories();

    result.fold(
      (error) => emit(CategoriesFailure(error)),
      (categories) => emit(CategoriesSuccess(categories)),
    );
  }
}
