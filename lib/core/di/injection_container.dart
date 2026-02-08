import 'package:flutter_app/features/login/presentation/cubit/login_cubit.dart';
import 'package:flutter_app/features/recipes/data/data_sources/recipes_remote_datasource.dart';
import 'package:flutter_app/features/recipes/data/repositories/recipes_repository_impl.dart';
import 'package:flutter_app/features/recipes/domain/repository/recipes_repository.dart';
import 'package:flutter_app/features/recipes/domain/use_cases/get_recipe_by_id.dart';
import 'package:flutter_app/features/recipes/domain/use_cases/get_recipes.dart';
import 'package:flutter_app/features/recipes/presentation/cubit/recipe_by_id/recipes_cubit.dart';
import 'package:flutter_app/features/recipes/presentation/cubit/recipes/recipes_cubit.dart';
import 'package:flutter_app/features/splash/presentation/cubit/splash_cubit.dart';
import 'package:flutter_app/features/users/data/data_resources/users_remote_data_source.dart';
import 'package:flutter_app/features/users/data/repositories/users_repositories_impl.dart';
import 'package:flutter_app/features/users/domain/repositories/users_repositories.dart';
import 'package:flutter_app/features/users/domain/use_cases/get_user_by_id.dart';
import 'package:flutter_app/features/users/domain/use_cases/get_users.dart';
import 'package:flutter_app/features/users/presentation/cubit/users/users_cubit.dart';
import 'package:flutter_app/features/users/presentation/cubit/users_by_id/cubit/users_by_id_cubit.dart';
import 'package:get_it/get_it.dart';
import '../network/api_client.dart';
import '../../features/products/domain/usecases/get_products.dart';
import '../../features/products/domain/usecases/get_product_by_id.dart';
import '../../features/products/domain/repositories/product_repository.dart';
import '../../features/products/data/repositories/product_repository_impl.dart';
import '../../features/products/data/data_sources/product_remote_data_source.dart';
import '../../features/products/presentation/cubit/products/products_cubit.dart';
import '../../features/products/presentation/cubit/product_details/product_details_cubit.dart';

// GetIt instance - Dependency Injection Container
final getIt = GetIt.instance;

/// Initialize all dependencies
/// يتم استدعاء هذه الدالة في main() قبل runApp()
Future<void> setupDependencies() async {
  // 1. Register ApiClient (Network Layer)
  getIt.registerLazySingleton<ApiClient>(() => ApiClient());
  
  // 2. Register Data Sources
  getIt.registerLazySingleton<ProductRemoteDataSource>(
    () => ProductRemoteDataSource(getIt<ApiClient>()),
  );
  
  // 3. Register Repositories
  getIt.registerLazySingleton<ProductRepository>(
    () => ProductRepositoryImpl(getIt<ProductRemoteDataSource>()),
  );
  
  // 4. Register Use Cases
  getIt.registerLazySingleton<GetProducts>(
    () => GetProducts(getIt<ProductRepository>()),
  );
  
  getIt.registerLazySingleton<GetProductById>(
    () => GetProductById(getIt<ProductRepository>()),
  );
  
  // 5. Register Cubits (State Management)
  // Factory: creates new instance every time (for each screen)
  getIt.registerFactory<ProductsCubit>(
    () => ProductsCubit(getIt<GetProducts>()),
  );
  
  getIt.registerFactory<ProductDetailsCubit>(
    () => ProductDetailsCubit(getIt<GetProductById>()),
  );





//users

 getIt.registerLazySingleton<UsersRemoteDataSource>(
    () => UsersRemoteDataSource(getIt<ApiClient>()),
  );
  
  // 3. Register Repositories
  getIt.registerLazySingleton<UsersRepositories>(
    () => UsersRepositoriesImpl(getIt<UsersRemoteDataSource>()),
  );
  
  // 4. Register Use Cases
  getIt.registerLazySingleton<GetUsers>(
    () => GetUsers(getIt<UsersRepositories>()),
  );
  
  getIt.registerLazySingleton<GetUserById>(
    () => GetUserById(getIt<UsersRepositories>()),
  );
  
  // 5. Register Cubits (State Management)
  // Factory: creates new instance every time (for each screen)
  getIt.registerFactory<UsersCubit>(
    () => UsersCubit(getIt<GetUsers>()),
  );
  
  getIt.registerFactory<UsersByIdCubit>(
    () => UsersByIdCubit(getIt<GetUserById>()),
  );


//splash
  getIt.registerFactory<SplashCubit>(
    () => SplashCubit(),
  );


//login
  getIt.registerFactory<LoginCubit>(
    () => LoginCubit(),
  );


  //recipes
   
 getIt.registerLazySingleton<RecipesRemoteDatasource>(
    () => RecipesRemoteDatasource(getIt<ApiClient>()),
  );
   // Factory: creates new instance every time (for each screen)
  getIt.registerFactory<RecipesCubit>(
    () => RecipesCubit(getIt<GetRecipes>()),
  );

  
  
  // 3. Register Repositories
  getIt.registerLazySingleton<RecipesRepository>(
    () => RecipesRepositoryImpl(getIt<RecipesRemoteDatasource>()),
  );
  
  // 4. Register Use Cases
  getIt.registerLazySingleton<GetRecipes>(
    () => GetRecipes(getIt<RecipesRepository>()),
  );
  
  getIt.registerLazySingleton<GetRecipeById>(
    () => GetRecipeById(getIt<RecipesRepository>()),
  );
//recipe by id
 getIt.registerFactory<RecipeByIdCubit>(
    () => RecipeByIdCubit(getIt<GetRecipeById>()),
  );
  
//  getIt.registerLazySingleton<GetRecipeById>(
//     () => GetRecipeById(getIt<RecipesRepository>()),
//   );
  

}

