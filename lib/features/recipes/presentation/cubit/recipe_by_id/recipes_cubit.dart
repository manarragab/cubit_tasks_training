import 'package:bloc/bloc.dart';
import 'package:flutter_app/core/utils/result.dart';
import 'package:flutter_app/features/recipes/domain/entities/recipe_by_id.dart';
import 'package:flutter_app/features/recipes/domain/use_cases/get_recipe_by_id.dart';
import 'package:flutter_app/features/recipes/presentation/cubit/recipe_by_id/recipes_state.dart';


class RecipeByIdCubit extends Cubit<RecipeByIdState> {
GetRecipeById getRecipeById;
 
  RecipeByIdCubit(this.getRecipeById ): super(RecipeByIdInitial());

  Future<void> getRecipe(int id) async {
    emit((RecipeByIdLoading()));
    final result = await getRecipeById(id);
    if (result is Success<RecipeById>) {
      emit(RecipeByIdLoaded(result.data));
    } else if (result is Error<RecipeById>) {
      emit(RecipeByIdError("${result.failure}"));
    }
  }
 

}
