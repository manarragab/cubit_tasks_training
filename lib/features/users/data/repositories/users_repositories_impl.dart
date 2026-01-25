import 'package:flutter_app/features/users/data/data_resources/users_remote_data_source.dart';
import 'package:flutter_app/features/users/domain/entities/users.dart';
import 'package:flutter_app/features/users/domain/repositories/users_repositories.dart';

import '../../../../core/utils/result.dart';
import '../../../../core/errors/failures.dart';
import '../../../../core/errors/exceptions.dart';

class UsersRepositoriesImpl implements UsersRepositories {
  final UsersRemoteDataSource remoteDataSource;

  UsersRepositoriesImpl(this.remoteDataSource);

  @override
  Future<Result<List<Users>>> getUsers() async {
    try {
      final models = await remoteDataSource.getUsers();
      final entities = models.map((model) => model.toEntity()).toList();
      return Success(entities);
    } catch (e) {
      return _handleError(e);
    }
  }

  @override
  Future<Result<Users>> getUserById(int id) async {
    try {
      final model = await remoteDataSource.getUserById(id);
      return Success(model.toEntity());
    } catch (e) {
      return _handleError(e);
    }
  }

  Result<T> _handleError<T>(dynamic error) {
    if (error is ServerException) {
      return Error(ServerFailure(error.message));
    } else if (error is NetworkException) {
      return Error(NetworkFailure(error.message));
    } else if (error is CacheException) {
      return Error(CacheFailure(error.message));
    } else {
      return Error(UnknownFailure('An unknown error occurred'));
    }
  }
}

