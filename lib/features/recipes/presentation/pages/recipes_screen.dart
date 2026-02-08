import 'package:flutter/material.dart';
import 'package:flutter/widgets.dart';
import 'package:flutter_app/core/di/injection_container.dart';
import 'package:flutter_app/core/res/configuration/image/custom_image.dart';
import 'package:flutter_app/core/res/router/cubit_router.dart';
import 'package:flutter_app/core/routes/app_routes.dart';
import 'package:flutter_app/features/recipes/presentation/cubit/recipes/recipes_cubit.dart';
import 'package:flutter_app/features/recipes/presentation/cubit/recipes/recipes_state.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class RecipesScreen extends StatefulWidget {
  const RecipesScreen({Key? key}) : super(key: key);

  @override
  State<RecipesScreen> createState() => _RecipesScreenState();
}

class _RecipesScreenState extends State<RecipesScreen> {
  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (context) => getIt<RecipesCubit>()..getRecipesList(),
      child: Scaffold(
        appBar: AppBar(
          title: const Text('Recipes Screen'),
        ),
        body: BlocConsumer<RecipesCubit , RecipesState>(
          listener: (context, state) {
           
          },
          builder: (context, state) {
            if(state is RecipesLoading){
              return const Center(child: CircularProgressIndicator(),);
            }
            else if(state is RecipesError){
              return Text("failure: ${state.message}");
            }
            else if (state is RecipesLoaded){

              if(state.recipes.isEmpty){
                return const Center(child: Text("No recipes found"),);
              }

              return ListView.builder(
                itemCount: state.recipes.first.recipes?.length ?? 0,
                itemBuilder: (context, index) {
                  final recipe = state.recipes.first.recipes?[index];
                  return InkWell(
                    onTap: (){
                      print("recipe id: ${recipe?.id}");
                      CustomNavigator.push(context , AppRoutes.recipe , arguments: recipe?.id);
                    },
                    child: Card(
                      
                      child: ListTile(
                        leading: Container(
                          width: 120,
                          height: 150,
                          child: ClipRRect(
                             borderRadius: BorderRadiusGeometry.only(topLeft: Radius.circular(10),bottomLeft: Radius.circular(10)),
         child: CustomImage.network(recipe?.image ?? "",width: 120 , height: 150 , fit: BoxFit.fill)),
                        ),
                        title: Text("${recipe?.name }" ),
                        
                       
                        subtitle: Column(
                    mainAxisAlignment: MainAxisAlignment.start,
                    crossAxisAlignment: CrossAxisAlignment.start,
                          children: [

                            Text("${recipe?.mealType }" ),
                           
                     Row(
                              children: [
                                Icon(Icons.remove_red_eye_outlined),
                                SizedBox(width: 5,),
                                Text("${recipe?.reviewCount  }" ),
                              ],
                            ),
                          ],
                        ),
                        trailing: Text("${recipe?.rating.toString()}" ),
                    
                      ),
                    ),
                  );
                },
           
          );
            }
            return const Text("data");
          },
          
        ),
      ),
    );
  }
}