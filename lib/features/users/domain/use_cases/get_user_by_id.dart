import 'package:flutter_app/features/users/domain/entities/users.dart';
import 'package:flutter_app/features/users/domain/repositories/users_repositories.dart';

import '../../../../core/utils/result.dart';

class GetUserById {
  final UsersRepositories repository;

  GetUserById(this.repository);

  Future<Result<Users>> call(int id) {
    return repository.getUserById(id);
  }
}

