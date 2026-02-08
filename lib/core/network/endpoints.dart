class Endpoints {
  // Products
  static const String products = '/products';
  static String productById(int id) => '/products/$id';

  //users
  static const String users = '/users';
  static String userById(int id) => '/$id';


  //recipes
  static const String recipes = '/recipes';
  static String recipeById(int id) => '/recipes/$id';

}

