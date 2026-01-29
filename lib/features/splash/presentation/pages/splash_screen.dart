import 'package:flutter/material.dart';
import 'package:flutter_app/core/di/injection_container.dart';
import 'package:flutter_app/core/res/router/cubit_router.dart';
import 'package:flutter_app/core/routes/app_routes.dart';
import 'package:flutter_app/features/splash/presentation/cubit/splash_cubit.dart';
import 'package:flutter_app/features/splash/presentation/cubit/splash_state.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class SplashScreen extends StatelessWidget {
  const SplashScreen({Key? key}) : super(key: key);


  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (context) => getIt<SplashCubit>()..splashDots(),
      child: Scaffold(
        body: BlocBuilder<SplashCubit, SplashState>(
          builder: (context, state) {

            int currentIndex = 0;
            if (state is SplashFinished) {
              currentIndex = state.index;
            }

            return Column(
              children: [
                const SizedBox(height: 40), 

                Row(
                  children: [
                    Text(
                      '   ${context.read<SplashCubit>().nums[currentIndex]}/3',
                      style: const TextStyle(
                        fontSize: 20,
                        fontWeight: FontWeight.bold,
                        color: Colors.grey,
                      ),
                    ),
Spacer(),
                    InkWell(
                      onTap: () {
                        CustomNavigator.pushReplacement(context, AppRoutes.login);
                        },
                      child: Text("Skip   ",
                        style: TextStyle(
                          fontSize: 18,
                          fontWeight: FontWeight.bold,
                          color: Colors.pink[200],
                        ),
                      ),
                    ),
                  ],
                ),

                const Spacer(), 

                Text(
                  context.read<SplashCubit>().txts[currentIndex],
                  style: const TextStyle(
                    fontSize: 24,
                    fontWeight: FontWeight.bold,
                  ),
                  textAlign: TextAlign.center,
                ),

                const SizedBox(height: 20),

                Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    ...List.generate(3, (index) {
                      final isActive = currentIndex == index;

                      return AnimatedContainer(
                        duration: const Duration(milliseconds: 300),
                        margin: const EdgeInsets.only(left: 10),
                        width: isActive ? 20 : 10,
                        height: isActive ? 14 : 10,
                        decoration: BoxDecoration(
                          color: isActive ? Colors.pink[200] : Colors.grey,
                          shape: BoxShape.circle,
                        ),
                      );
                    }),
                  ],
                ),

                const Spacer(), 
              ],
            );
          },
        ),
      ),
    );
  }
}
