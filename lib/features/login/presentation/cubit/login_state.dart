import 'package:equatable/equatable.dart';
import '../../../../../core/errors/failures.dart';

abstract class LoginState extends Equatable {
  const LoginState();

  @override
  List<Object> get props => [];
}

class LoginInitial extends LoginState {}

class LoginLoading extends LoginState {}

class LoginSuccess extends LoginState {
  
  @override
  List<Object> get props => [];
}

class LoginError extends LoginState {
  final Failure failure;

  const LoginError(this.failure);

  @override
  List<Object> get props => [failure];
}

class RememberMe extends LoginState {
   bool isChecked;

   RememberMe(this.isChecked);

  @override
  List<Object> get props => [isChecked];
}

