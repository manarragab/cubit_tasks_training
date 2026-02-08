import 'package:flutter_app/features/recipes/domain/entities/all_recipes.dart';
import 'package:flutter_app/features/recipes/domain/repository/recipes_repository.dart';

import '../../../../core/utils/result.dart';

class GetRecipes {
  final RecipesRepository repository;

  GetRecipes(this.repository);

  Future<Result<List<AllRecipes>>> call() {
    return repository.getRecipes();
  }
}

