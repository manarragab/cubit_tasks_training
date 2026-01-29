import 'package:flutter/material.dart';
import 'package:flutter_app/features/users/domain/entities/users.dart';
import 'package:flutter_app/features/users/domain/use_cases/get_users.dart';
import 'package:flutter_app/features/users/presentation/cubit/users/users_state.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import '../../../../../core/utils/result.dart';

class UsersCubit extends Cubit<UsersState> {
  final GetUsers getUsers;

  UsersCubit(this.getUsers) : super(UsersInitial());

  List<Users> _allUsers = [];

  Future<void> getUsersList() async {
    emit(UsersLoading());
    final result = await getUsers();
    if (result is Success<List<Users>>) {
      _allUsers = result.data;
      emit(UsersLoaded(_allUsers));
    } else if (result is Error<List<Users>>) {
      emit(UsersError(result.failure));
    }
  }

TextEditingController   searchController = TextEditingController();
  void searchUsers(String query) {
    if (query.isEmpty) {
      emit(UsersLoaded(_allUsers));
      return;
    }
      final filteredUsers = _allUsers.where((user) {

      final firstName = user.name?.firstname?.toLowerCase() ?? '';
      final lastName = user.name?.lastname?.toLowerCase() ?? '';
      final email = user.email?.toLowerCase() ?? '';

      return firstName.contains(query.toLowerCase()) ||
          lastName.contains(query.toLowerCase()) ||
          email.contains(query.toLowerCase());
    }).toList();

    emit(UsersLoaded(filteredUsers));
  }


@override
Future<void> close() {
  searchController.dispose();
  return super.close();
}



}
