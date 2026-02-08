import 'package:flutter/material.dart';
import 'package:flutter_app/core/di/injection_container.dart';
import 'package:flutter_app/core/res/configuration/image/custom_image.dart';
import 'package:flutter_app/features/recipes/presentation/cubit/recipe_by_id/recipes_cubit.dart';
import 'package:flutter_app/features/recipes/presentation/cubit/recipe_by_id/recipes_state.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class RecipeScreen extends StatelessWidget {
  const RecipeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final recipeId = ModalRoute.of(context)?.settings.arguments as int?;

    if (recipeId == null) {
      return const Scaffold(
        body: Center(child: Text("No recipe ID passed")),
      );
    }

    return BlocProvider(
      create: (context) => getIt<RecipeByIdCubit>()..getRecipe(recipeId),
      child: Scaffold(
        appBar: AppBar(title: const Text("Recipe Details Screen")),
        body: BlocBuilder<RecipeByIdCubit, RecipeByIdState>(
          builder: (context, state) {
            if (state is RecipeByIdLoading) {
              return const Center(child: CircularProgressIndicator());
            } else if (state is RecipeByIdError) {
              return Center(child: Text(state.message));
            } else if (state is RecipeByIdLoaded) {
              final recipeById = state.recipeById;
              return SizedBox(
                width: double.infinity,
               
                child: Card(
                
                  child: Container(
                     padding:  const EdgeInsets.all(16.0),
                    child: ListView(
                      children: [
                          SizedBox(height: 10,),

                        CustomImage.network(
                          recipeById.image ?? "",
                          width: 200,
                          height: 200,
                        ),
                        
                    SizedBox(height: 10,),
                    Text("Recipe name:-", style: TextStyle(fontWeight: FontWeight.bold , color: Colors.pinkAccent),),
                        
                        Text(". ${recipeById.name ??""} "),
                    
                    SizedBox(height: 10,),
                        Text("Meal Type:- ", style: TextStyle(fontWeight: FontWeight.bold , color: Colors.pinkAccent),),

                        
                        Text("${recipeById.mealType ?? ""}" ),
                        
                    SizedBox(height: 10,),
                    Text("Ingredients:-" , style: TextStyle(fontWeight: FontWeight.bold , color: Colors.pinkAccent),),
                         ...List.generate(recipeById.ingredients?.length ?? 0, (ingredientIndex) =>
                                  Text("- ${recipeById.ingredients?[ingredientIndex]}" )),
                            
                    SizedBox(height: 10,),
                    Text("Instructions:-" , style: TextStyle(fontWeight: FontWeight.bold , color: Colors.pinkAccent),),
                         ...List.generate(recipeById.instructions?.length ?? 0, (instructionIndex) =>
                                  Text("${instructionIndex + 1}- ${recipeById.instructions?[instructionIndex]}" )),
                     
               SizedBox(height: 10,),
                        Text("Preparation Time:- ", style: TextStyle(fontWeight: FontWeight.bold , color: Colors.pinkAccent),),

                        
                        Text("${recipeById.prepTimeMinutes ?? ""} Minutes" ),



                        SizedBox(height: 10,),
                        Text("Cooking Time:- ", style: TextStyle(fontWeight: FontWeight.bold , color: Colors.pinkAccent),),

                        
                        Text("${recipeById.cookTimeMinutes ?? ""} Minutes" ),


                        SizedBox(height: 10,),
                        Text("Servings:- ", style: TextStyle(fontWeight: FontWeight.bold , color: Colors.pinkAccent),),

                        
                        Text("${recipeById.servings ?? ""}" ),

                        SizedBox(height: 10,),
                        Text("Difficulty:- ", style: TextStyle(fontWeight: FontWeight.bold , color: Colors.pinkAccent),),

                        
                        Text("${recipeById.difficulty ?? ""}" ),

                        SizedBox(height: 10,),
                        Text("Cuisine:- ", style: TextStyle(fontWeight: FontWeight.bold , color: Colors.pinkAccent),),

                        
                        Text("${recipeById.cuisine ?? ""}" ),

                        SizedBox(height: 10,),
                        Text("Calories Per Serving:- ", style: TextStyle(fontWeight: FontWeight.bold , color: Colors.pinkAccent),),

                        
                        Text("${recipeById.caloriesPerServing ?? ""}" ),

                        SizedBox(height: 10,),
                        Text("Tags:- ", style: TextStyle(fontWeight: FontWeight.bold , color: Colors.pinkAccent),),

                        
                        Text("${recipeById.tags ?? ""}" ),

                        SizedBox(height: 10,),
                        Text("Rating:- ", style: TextStyle(fontWeight: FontWeight.bold , color: Colors.pinkAccent),),

                        
                        Text("${recipeById.rating ?? ""}" ),

                        SizedBox(height: 10,),
                        Text("Review Count:- ", style: TextStyle(fontWeight: FontWeight.bold , color: Colors.pinkAccent),),

                        
                        Text("${recipeById.reviewCount ?? ""}" ),


                      
                        
                      ],
                    ),
                  ),
                ),
              );
            }
            return Container();
          },
        ),
      ),
    );
  }
}
