import 'package:flutter_app/features/recipes/data/data_sources/recipes_remote_datasource.dart';
import 'package:flutter_app/features/recipes/domain/entities/all_recipes.dart';
import 'package:flutter_app/features/recipes/domain/repository/recipes_repository.dart';
import '../../../../core/utils/result.dart';
import '../../../../core/errors/failures.dart';
import '../../../../core/errors/exceptions.dart';
import '../../domain/entities/recipe_by_id.dart';

class RecipesRepositoryImpl implements RecipesRepository {
  final RecipesRemoteDatasource remoteDataSource;

  RecipesRepositoryImpl(this.remoteDataSource);

  @override
  Future<Result<List<AllRecipes>>> getRecipes() async {
    try {
      final models = await remoteDataSource.getRecipes();
      final entities = models.map((model) => model.toEntity()).toList();
      print("Entities: $entities");
      return Success(entities);
    } catch (e) {
      return _handleError(e);
    }
  }

  @override
  Future<Result<RecipeById>> getRecipeById(int id) async {
    try {
      final model = await remoteDataSource.getRecipeById(id);
      return Success(model.toEntity());
    } catch (e) {
      return _handleError(e);
    }
  }

  Result<T> _handleError<T>(dynamic error) {
    if (error is ServerException) {
      return Error(ServerFailure(error.message));
    } else if (error is NetworkException) {
      return Error(NetworkFailure(error.message));
    } else if (error is CacheException) {
      return Error(CacheFailure(error.message));
    } else {
      return Error(UnknownFailure('An unknown error occurred'));
    }
  }
  
 
}

