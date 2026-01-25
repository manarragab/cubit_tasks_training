import 'package:bloc/bloc.dart';
import 'package:flutter_app/core/utils/result.dart';
import 'package:flutter_app/features/users/domain/entities/users.dart';
import 'package:flutter_app/features/users/domain/use_cases/get_user_by_id.dart';
import 'package:flutter_app/features/users/presentation/cubit/users_by_id/cubit/users_by_id_state.dart';

class UsersByIdCubit extends Cubit<UsersByIdState> {
  final GetUserById getUserById;

  UsersByIdCubit(this.getUserById ) : super( UsersByIdInitial());


Future<void> getUserByIdd(int id) async {
    emit(UsersByIdLoading());
    final result = await getUserById(id);
    if (result is Success<Users>) {
      emit(UsersByIdLoaded(result.data));
    } else if (result is Error<Users>) {
      emit(UsersByIdError(result.failure));
    }
  }


}