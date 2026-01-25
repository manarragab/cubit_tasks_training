import 'package:flutter/widgets.dart';
import 'package:flutter_app/features/login/presentation/login_screen.dart';
import 'package:flutter_app/features/products/presentation/pages/products_page.dart';
import 'package:flutter_app/features/users/presentation/pages/users_screen.dart';

class AppRoutes {
  static const products = '/products';
  static const details = '/details';
  static const users = '/users';
  static const detailsUser = '/details_user';
  static const login = '/login';


  static Map<String, WidgetBuilder> get routes {
    return {
      products: (context) => const ProductsPage(),
      // details: (context) => const ProductDetailsPage(),
      users: (context) => UsersScreen(),
      // detailsUser: (context) => const UserDetailsPage(),
     login: (context) => const LoginScreen(),

    };
  }


}
