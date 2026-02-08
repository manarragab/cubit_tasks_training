
import 'package:equatable/equatable.dart';
import 'package:flutter_app/features/recipes/domain/entities/all_recipes.dart';
import 'package:flutter_app/features/recipes/domain/entities/recipe_by_id.dart';

abstract class RecipeByIdState extends Equatable {
  const RecipeByIdState();

  @override
  List<Object> get props => [];
}

class RecipeByIdInitial extends RecipeByIdState {}

class RecipeByIdLoading extends RecipeByIdState {}

class RecipeByIdLoaded extends RecipeByIdState {
  final RecipeById recipeById;
  const RecipeByIdLoaded(this.recipeById);
  List<Object> get props => [recipeById];
} 

class RecipeByIdError extends RecipeByIdState {

String message;
RecipeByIdError(this.message);

}
