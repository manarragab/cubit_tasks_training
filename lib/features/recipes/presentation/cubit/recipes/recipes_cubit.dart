import 'package:bloc/bloc.dart';
import 'package:flutter_app/core/utils/result.dart';
import 'package:flutter_app/features/recipes/domain/entities/all_recipes.dart';
import 'package:flutter_app/features/recipes/domain/use_cases/get_recipe_by_id.dart';
import 'package:flutter_app/features/recipes/domain/use_cases/get_recipes.dart';
import 'package:flutter_app/features/recipes/presentation/cubit/recipes/recipes_state.dart';


class RecipesCubit extends Cubit<RecipesState> {
GetRecipes getRecipes;
 
  RecipesCubit(this.getRecipes ): super(RecipesInitial());

  Future<void> getRecipesList() async {
    emit((RecipesLoading()));
    final result = await getRecipes();
    print("GetRecipes result: $result");
    if (result is Success<List<AllRecipes>>) {
      emit(RecipesLoaded(result.data));
      print("GetRecipes data: ${result.data}");
    } else if (result is Error<List<AllRecipes>>) {
      emit(RecipesError("${result.failure}"));
      print("GetRecipes error: ${result.failure}");
    }
  }
 

}
