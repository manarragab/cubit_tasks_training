import 'package:flutter/material.dart';
import 'package:flutter_app/features/calculator/presentation/cubit/calculator_state.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
class CalculatorCubit extends Cubit<CalculatorState> {
  CalculatorCubit() : super(CalculatorInitial());

  TextEditingController firstNumController = TextEditingController();
  TextEditingController secondNumController = TextEditingController();

  List<String> icons = ['+', '-', '×', '÷'];
  List<int> nums = [0, 0];
  int result = 0;
  String op="";

  void add() {
    result = nums[0] + nums[1];
    emit(Add(nums));
  }

  void sub() {
    result = nums[0] - nums[1];
    emit(Sub(nums));
  }

  void mult() {
    result = nums[0] * nums[1];
    emit(Mult(nums));
  }

  void div() {
    if (nums[1] == 0) {
      emit(DivError());
    } else {
      result = nums[0] ~/ nums[1];
      emit(Div(nums));
    }
  }

  void calculate(String op) {
    switch (op) {
      case '+':
        add();
        break;
      case '-':
        sub();
        break;
      case '*':
        mult();
        break;
      case '/':
        div();
        break;
    }
  }

  void clearFields() {
    firstNumController.clear();
    secondNumController.clear();
    nums = [0, 0];
    op="";
    emit(ClearFields());
  }



  void clearResult() {
    result = 0;
    emit(ClearResult());
  }
}
