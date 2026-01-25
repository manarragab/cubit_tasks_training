import 'package:flutter_app/features/users/domain/entities/users.dart';
import 'package:flutter_app/features/users/domain/repositories/users_repositories.dart';
import '../../../../core/utils/result.dart';

class GetUsers {
  final UsersRepositories repository;

  GetUsers(this.repository);

  Future<Result<List<Users>>> call() {
    return repository.getUsers();
  }


}

