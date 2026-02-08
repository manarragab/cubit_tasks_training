import 'package:flutter_app/features/recipes/data/models/all_recipes/recipes_model.dart';
import 'package:flutter_app/features/recipes/domain/entities/all_recipes.dart';

class AllRecipesModel {
  List<RecipesModel>? recipes;
  int? total;
  int? skip;
  int? limit;

  AllRecipesModel({this.recipes, this.total, this.skip, this.limit});

  AllRecipesModel.fromJson(Map<String, dynamic> json) {
    recipes = json["recipes"] == null ? null : (json["recipes"] as List).map((e) => RecipesModel.fromJson(e)).toList();
    total = json["total"];
    skip = json["skip"];
    limit = json["limit"];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> _data = <String, dynamic>{};
    if(recipes != null) {
      _data["recipes"] = recipes?.map((e) => e.toJson()).toList();
    }
    _data["total"] = total;
    _data["skip"] = skip;
    _data["limit"] = limit;
    return _data;
  }

   AllRecipes toEntity() {
    return AllRecipes(recipes: recipes?.map((e) => e.toEntity()).toList(), total: total, skip: skip, limit: limit);
  }
}
