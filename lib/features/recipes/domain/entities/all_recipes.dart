import 'package:equatable/equatable.dart';
import 'package:flutter_app/features/recipes/domain/entities/recipess.dart';

class AllRecipes extends Equatable {
  List<Recipess>? recipes;
  int? total;
  int? skip;
  int? limit;

  AllRecipes({this.recipes, this.total, this.skip, this.limit});

  @override
  List<Object?> get props => [recipes, total, skip, limit];

}