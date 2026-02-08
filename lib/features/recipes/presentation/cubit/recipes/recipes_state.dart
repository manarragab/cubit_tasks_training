
import 'package:equatable/equatable.dart';
import 'package:flutter_app/features/recipes/domain/entities/all_recipes.dart';

abstract class RecipesState extends Equatable {
  const RecipesState();

  @override
  List<Object> get props => [];
}

class RecipesInitial extends RecipesState {}

class RecipesLoading extends RecipesState {}

class RecipesLoaded extends RecipesState {
  final List<AllRecipes> recipes;
  const RecipesLoaded(this.recipes);
  @override
  List<Object> get props => [recipes];
} 

class RecipesError extends RecipesState {
String message;
RecipesError(this.message);

}
