import 'package:equatable/equatable.dart';

abstract class SplashState extends Equatable {
  const SplashState();

  @override
  List<Object> get props => [];
}

class SplashInitial extends SplashState {}

class SplashFinished extends SplashState {
  final int index;

  const SplashFinished(this.index);

  @override
  List<Object> get props => [index];
}


class SplashNavigate extends SplashState {
}
