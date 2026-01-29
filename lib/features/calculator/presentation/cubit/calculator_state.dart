import 'package:equatable/equatable.dart';

abstract class CalculatorState extends Equatable {
  const CalculatorState();

  @override
  List<Object> get props => [];
}

class CalculatorInitial extends CalculatorState {}

class Add extends CalculatorState {
  final List<int> nums;
  const Add(this.nums);

  @override
  List<Object> get props => [nums];
}


class Sub extends CalculatorState {
  final List<int> nums;
  const Sub(this.nums);

  @override
  List<Object> get props => [nums];
}

class Mult extends CalculatorState {
  final List<int> nums;
  const Mult(this.nums);

  @override
  List<Object> get props => [nums];
}

class Div extends CalculatorState {
  final List<int> nums;
  const Div(this.nums);

  @override
  List<Object> get props => [nums];
}

class Result extends CalculatorState {
  final double result;
  const Result(this.result);

  @override
  List<Object> get props => [result];
}

class ClearFields extends CalculatorState {

  @override
  List<Object> get props => [];
}
class ClearResult extends CalculatorState {

  @override
  List<Object> get props => [];
}
class CalcUpdate extends CalculatorState {}

class DivError extends CalculatorState {}