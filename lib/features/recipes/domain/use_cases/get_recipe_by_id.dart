import 'package:flutter_app/features/recipes/domain/entities/recipe_by_id.dart';
import 'package:flutter_app/features/recipes/domain/repository/recipes_repository.dart';
import '../../../../core/utils/result.dart';

class GetRecipeById {
  final RecipesRepository repository;

  GetRecipeById(this.repository);

  Future<Result<RecipeById>> call(int id) {
    return repository.getRecipeById(id);
  }
}

