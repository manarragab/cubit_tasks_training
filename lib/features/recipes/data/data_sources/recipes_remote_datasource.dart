import 'package:flutter_app/features/recipes/data/models/all_recipes/all_recipes_models.dart';
import 'package:flutter_app/features/recipes/data/models/recipe_by_id/recipe_by_id_model.dart';

import '../../../../core/network/api_client.dart';
import '../../../../core/network/endpoints.dart';
import '../../../../core/errors/exceptions.dart';

class RecipesRemoteDatasource {
  final ApiClient apiClient;

  RecipesRemoteDatasource(this.apiClient);

  // Future<List<AllRecipesModel>> getRecipes() async {
  //   try {
  //     final response = await apiClient.get(Endpoints.recipes);
  //           print("data: ${response.data}");

  //     final List<dynamic> data = response.data;
  //     return data.map((json) => AllRecipesModel.fromJson(json)).toList();
  //   } catch (e) {
  //     throw ServerException('Failed to get recipes: ${e.toString()}');
  //   }
  // }

Future<List<AllRecipesModel>> getRecipes() async {
  try {
    final response = await apiClient.get(Endpoints.recipes);

    print("RAW DATA: ${response.data}");

    final model = AllRecipesModel.fromJson(response.data);

    return [model];
  } catch (e) {
    print("REMOTE ERROR: $e");
    throw ServerException('Failed to get recipes: ${e.toString()}');
  }
}

//   Future<AllRecipesModel> getRecipes() async {
//   try {
//     final response = await apiClient.get(Endpoints.recipes);
//     return AllRecipesModel.fromJson(response.data);
//   } catch (e) {
//     throw ServerException('Failed to get recipes: ${e.toString()}');
//   }
// }


  Future<RecipeByIdModel> getRecipeById(int id) async {
    try {
      final response = await apiClient.get(Endpoints.recipeById(id)
      );
      return RecipeByIdModel.fromJson(response.data);
    } catch (e) {
      throw ServerException('Failed to get recipe by id $id: ${e.toString()}');
    }
  }
}

