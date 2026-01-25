import 'package:flutter_app/features/users/domain/entities/users.dart';
import '../../../../core/utils/result.dart';

abstract class UsersRepositories {

  Future<Result<List<Users>>> getUsers();
  Future<Result<Users>> getUserById(int id);
  
}

