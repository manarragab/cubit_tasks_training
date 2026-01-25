import 'package:equatable/equatable.dart';
import 'package:flutter_app/core/errors/failures.dart';
import 'package:flutter_app/features/users/domain/entities/users.dart';


abstract class UsersByIdState extends Equatable {
  const UsersByIdState();

  @override
  List<Object?> get props => [];
}

class UsersByIdInitial extends UsersByIdState {}

class UsersByIdLoading extends UsersByIdState {}

class UsersByIdLoaded extends UsersByIdState {
  final Users users;

  const UsersByIdLoaded(this.users);

  @override
   List<Object?> get props => [users];
}

class UsersByIdError extends UsersByIdState {
  final Failure failure;

  const UsersByIdError(this.failure);

  @override
   List<Object?> get props => [failure];
}

