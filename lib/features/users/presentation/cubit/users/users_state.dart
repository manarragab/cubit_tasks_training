import 'package:equatable/equatable.dart';
import 'package:flutter_app/features/users/domain/entities/users.dart';
import '../../../../../core/errors/failures.dart';

abstract class UsersState extends Equatable {
  const UsersState();

  @override
  List<Object> get props => [];
}

class UsersInitial extends UsersState {}

class UsersLoading extends UsersState {}

class UsersLoaded extends UsersState {
  final List<Users> users;

  const UsersLoaded(this.users);

  @override
  List<Object> get props => [users];
}

class UsersError extends UsersState {
  final Failure failure;

  const UsersError(this.failure);

  @override
  List<Object> get props => [failure];
}

