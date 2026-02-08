import 'package:flutter/widgets.dart';
import 'package:flutter_app/features/calculator/presentation/pages/calculator_screen.dart';
import 'package:flutter_app/features/login/presentation/pages/login_screen.dart';
import 'package:flutter_app/features/products/presentation/pages/products_page.dart';
import 'package:flutter_app/features/recipes/presentation/pages/recipe_screen.dart';
import 'package:flutter_app/features/recipes/presentation/pages/recipes_screen.dart';
import 'package:flutter_app/features/splash/presentation/pages/first_splash_screen.dart';
import 'package:flutter_app/features/splash/presentation/pages/splash_screen.dart';
import 'package:flutter_app/features/users/presentation/pages/users_screen.dart';

class AppRoutes {
    static const splash = '/splash';
        static const firstSplash = '/firstSplash';

  static const products = '/products';
  static const details = '/details';
  static const users = '/users';
  static const detailsUser = '/details_user';
  static const login = '/login';
  static const calculator = '/calculator';
  static const recipes = '/recipes';
    static const recipe = '/recipe';



  static Map<String, WidgetBuilder> get routes {
    return {
      products: (context) => const ProductsPage(),
      // details: (context) => const ProductDetailsPage(),
      users: (context) => UsersScreen(),
      // detailsUser: (context) => const UserDetailsPage(),
     login: (context) => const LoginScreen(),
    splash: (context) => const SplashScreen(),
    firstSplash: (context) => const FirstSplashScreen(),
        calculator: (context) =>  CalculatorScreen(),
        recipes: (context) => const RecipesScreen(),
        recipe: (context) => const RecipeScreen(),


    };
  }


}
