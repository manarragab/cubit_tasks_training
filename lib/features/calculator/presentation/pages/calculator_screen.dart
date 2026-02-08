import 'package:flutter/material.dart';
import 'package:flutter_app/core/res/configuration/text_field/text_field.dart';
import 'package:flutter_app/features/calculator/presentation/cubit/calculator_cubit.dart';
import 'package:flutter_app/features/calculator/presentation/cubit/calculator_state.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class CalculatorScreen extends StatefulWidget {
  CalculatorScreen({Key? key}) : super(key: key);

  @override
  State<CalculatorScreen> createState() => _CalculatorScreenState();
}

class _CalculatorScreenState extends State<CalculatorScreen> {
  int selectedIndex = -1;

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (context) => CalculatorCubit(),

      child: Scaffold(
        backgroundColor: Colors.white,
        appBar: AppBar(title: const Text('Calculator Screen')),
        body: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 16.0, vertical: 16.0),
          child: BlocConsumer<CalculatorCubit, CalculatorState>(
            listener: (context, state) {
              if (state is DivError) {
                ScaffoldMessenger.of(context).showSnackBar(
                  const SnackBar(content: Text("Cannot divide by zero")),
                );
              }
            },
            builder: (context, state) {
              final cubit = context.read<CalculatorCubit>();

              return ListView(
                children: [

                  Text("enter first num"),
                  CustomTextField.numberTextField(
                    controller: cubit.firstNumController,
                    (val) {
                      cubit.nums[0] = int.tryParse(val) ?? 0;
                      cubit.emit(CalcUpdate());
                    },
                  ),
                  SizedBox(height: 20),

                  Text("enter seconed num"),
                  CustomTextField.numberTextField(
                    controller: cubit.secondNumController,
                    (val) {
                      cubit.nums[1] = int.tryParse(val) ?? 0;
                      cubit.emit(CalcUpdate());
                    },
                  ),
                  SizedBox(height: 20),
                  Text(
                    "${cubit.firstNumController.text} ${cubit.op} ${cubit.secondNumController.text} = ",
                  ),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Text(
                        cubit.result.toString(),
                        textAlign: TextAlign.center,
                        style: TextStyle(
                          fontSize: 40,
                          fontWeight: FontWeight.bold,
                        ),
                      ),

                      GestureDetector(
                        onTap: () {
                          cubit.clearResult();
                        },
                        child: Card(
                          child: Icon(Icons.close, size: 30, color: Colors.red),
                        ),
                      ),
                    ],
                  ),

                  SizedBox(height: 20),
                  Container(
                    width: 200,
                    height: 250,
                    margin: EdgeInsets.symmetric(horizontal: 50),
                    child: GridView.builder(
                      itemCount: 4,
                      gridDelegate:
                          const SliverGridDelegateWithFixedCrossAxisCount(
                            crossAxisCount: 2,
                            mainAxisSpacing: 10,
                            crossAxisSpacing: 10,
                          ),
                      itemBuilder: (context, index) {
                        return InkWell(
                          onTap: () {
                            selectedIndex = index;
                            if (index == 0) {
                              cubit.op = "+";
                              cubit.emit(CalcUpdate());
                            } else if (index == 1) {
                              cubit.op = "-";
                            } else if (index == 2) {
                              cubit.op = "×";
                            } else if (index == 3) {
                              cubit.op = "÷";
                            }
                            cubit.emit(CalcUpdate());
                          },
                          child: Card(
                            child: Center(
                              child: Text(
                                cubit.icons[index],
                                style: TextStyle(
                                  fontSize: 50,
                                  fontWeight: FontWeight.bold,
                                ),
                              ),
                            ),
                          ),
                        );
                      },
                    ),
                  ),
                  Padding(
                    padding: const EdgeInsets.symmetric(horizontal: 100),
                    child: InkWell(
                      onTap: () {
                        if (selectedIndex == 0) {
                          cubit.calculate("+");
                        } else if (selectedIndex == 1) {
                          cubit.calculate("-");
                        } else if (selectedIndex == 2) {
                          cubit.calculate("*");
                        } else if (selectedIndex == 3) {
                          cubit.calculate("/");
                        }
                      },
                      child: Card(
                        color: const Color.fromARGB(255, 245, 211, 222),
                        child: Center(
                          child: Text(
                            "=",
                            style: TextStyle(
                              fontSize: 40,
                              fontWeight: FontWeight.bold,
                            ),
                          ),
                        ),
                      ),
                    ),
                  ),
                  SizedBox(height: 20),
                  GestureDetector(
                    onTap: () {
                      cubit.clearFields();
                    },
                    child: Card(
                      color: Colors.grey[300],
                      child: Center(
                        child: Text(
                          "Clear All",
                          style: TextStyle(
                            fontSize: 30,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                      ),
                    ),
                  ),
                ],
              );
            },
          ),
        ),
      ),
    );
  }
}
