
import 'package:flutter_app/features/recipes/domain/entities/all_recipes.dart';
import 'package:flutter_app/features/recipes/domain/entities/recipe_by_id.dart';
import '../../../../../core/utils/result.dart';

abstract class RecipesRepository {
  Future<Result<List<AllRecipes>>> getRecipes();
  Future<Result<RecipeById>> getRecipeById(int id);
}
