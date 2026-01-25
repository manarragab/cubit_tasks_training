import 'package:flutter_app/features/users/data/models/users_model.dart';

import '../../../../core/network/api_client.dart';
import '../../../../core/network/endpoints.dart';
import '../../../../core/errors/exceptions.dart';

class UsersRemoteDataSource {
  final ApiClient apiClient;

  UsersRemoteDataSource(this.apiClient);

  Future<List<UsersModel>> getUsers() async {
    try {
      final response = await apiClient.get(Endpoints.users);
      final List<dynamic> data = response.data;
      return data.map((json) => UsersModel.fromJson(json)).toList();
    } catch (e) {
      throw ServerException('Failed to get users: ${e.toString()}');
    }
  }

  Future<UsersModel> getUserById(int id) async {
    try {
      final response = await apiClient.get(Endpoints.userById(id));
      return UsersModel.fromJson(response.data);
    } catch (e) {
      throw ServerException('Failed to get user id: ${e.toString()}');
    }
  }
}

