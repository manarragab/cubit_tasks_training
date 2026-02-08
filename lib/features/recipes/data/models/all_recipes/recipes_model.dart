
import 'package:flutter_app/features/recipes/domain/entities/recipess.dart';

class RecipesModel {
  int? id;
  String? name;
  List<String>? ingredients;
  List<String>? instructions;
  int? prepTimeMinutes;
  int? cookTimeMinutes;
  int? servings;
  String? difficulty;
  String? cuisine;
  int? caloriesPerServing;
  List<String>? tags;
  int? userId;
  String? image;
  double? rating;
  int? reviewCount;
  List<String>? mealType;

  RecipesModel({this.id, this.name, this.ingredients, this.instructions, this.prepTimeMinutes, this.cookTimeMinutes, this.servings, this.difficulty, this.cuisine, this.caloriesPerServing, this.tags, this.userId, this.image, this.rating, this.reviewCount, this.mealType});

  RecipesModel.fromJson(Map<String, dynamic> json) {
    id = json["id"];
    name = json["name"];
    ingredients = json["ingredients"] == null ? null : List<String>.from(json["ingredients"]);
    instructions = json["instructions"] == null ? null : List<String>.from(json["instructions"]);
    prepTimeMinutes = json["prepTimeMinutes"];
    cookTimeMinutes = json["cookTimeMinutes"];
    servings = json["servings"];
    difficulty = json["difficulty"];
    cuisine = json["cuisine"];
    caloriesPerServing = json["caloriesPerServing"];
    tags = json["tags"] == null ? null : List<String>.from(json["tags"]);
    userId = json["userId"];
    image = json["image"];
rating = json["rating"] != null
    ? (json["rating"] is int
        ? (json["rating"] as int).toDouble()
        : double.tryParse(json["rating"].toString()))
    : null;
    reviewCount = json["reviewCount"];
    mealType = json["mealType"] == null ? null : List<String>.from(json["mealType"]);
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> _data = <String, dynamic>{};
    _data["id"] = id;
    _data["name"] = name;
    if(ingredients != null) {
      _data["ingredients"] = ingredients;
    }
    if(instructions != null) {
      _data["instructions"] = instructions;
    }
    _data["prepTimeMinutes"] = prepTimeMinutes;
    _data["cookTimeMinutes"] = cookTimeMinutes;
    _data["servings"] = servings;
    _data["difficulty"] = difficulty;
    _data["cuisine"] = cuisine;
    _data["caloriesPerServing"] = caloriesPerServing;
    if(tags != null) {
      _data["tags"] = tags;
    }
    _data["userId"] = userId;
    _data["image"] = image;
    _data["rating"] = rating;
    _data["reviewCount"] = reviewCount;
    if(mealType != null) {
      _data["mealType"] = mealType;
    }
    return _data;
  }


 Recipess toEntity() {
    return Recipess(
      id: id,
      name: name,
      ingredients: ingredients,
      instructions: instructions,
      prepTimeMinutes: prepTimeMinutes,
      cookTimeMinutes: cookTimeMinutes,
      servings: servings,
      difficulty: difficulty,
      cuisine: cuisine,
      caloriesPerServing: caloriesPerServing,
      tags: tags,
      userId: userId,
      image: image,
      rating: rating,
      reviewCount: reviewCount,
      mealType: mealType
    );
  }

}