import 'package:bloc/bloc.dart';
import 'package:flutter_app/features/login/presentation/cubit/login_state.dart';

class LoginCubit extends Cubit<LoginState> {
  LoginCubit() : super(LoginInitial());

  bool isChecked = false;

  void pressCheckbox() {
    isChecked = !isChecked;
    emit(RememberMe(isChecked));
    print("Cubit checkbox value is $isChecked");
  }




}
