import 'package:flutter_app/features/users/domain/entities/users.dart';
import 'package:flutter_app/features/users/domain/use_cases/get_user_by_id.dart';
import 'package:flutter_app/features/users/domain/use_cases/get_users.dart';
import 'package:flutter_app/features/users/presentation/cubit/users/users_state.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import '../../../../../core/utils/result.dart';

class UsersCubit extends Cubit<UsersState> {
  final GetUsers getUsers;

  UsersCubit(this.getUsers ) : super(UsersInitial());

  Future<void> getUsersList() async {
    emit(UsersLoading());
    final result = await getUsers();
    if (result is Success<List<Users>>) {
      emit(UsersLoaded(result.data));
    } else if (result is Error<List<Users>>) {
      emit(UsersError(result.failure));
    }
  }




}

