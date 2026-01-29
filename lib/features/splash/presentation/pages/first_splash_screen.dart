import 'package:flutter/material.dart';
import 'package:flutter_app/core/di/injection_container.dart';
import 'package:flutter_app/core/res/router/cubit_router.dart';
import 'package:flutter_app/core/routes/app_routes.dart';
import 'package:flutter_app/features/splash/presentation/cubit/splash_cubit.dart';
import 'package:flutter_app/features/splash/presentation/cubit/splash_state.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

//BlocListener => TO excute action , and this action not want rebuild UI
//BlockProvider => to provide cubit to subtree
//BlocBuilder => to rebuild UI based on state

class FirstSplashScreen extends StatelessWidget {
  const FirstSplashScreen({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (context) => getIt<SplashCubit>()..firstSplash(),
      child: BlocListener <SplashCubit, SplashState>(
        listener: (context, state) {
          if (state is SplashNavigate) {
            CustomNavigator.pushReplacement(context, AppRoutes.splash);
          }
        },
        child: Scaffold(
          body: Center(
            child: Text(
              'Welcome to the First Splash Screen',
              style: TextStyle(
                fontSize: 24,
                fontWeight: FontWeight.bold,
              ),
            ),
          ),
        ),
      ),
    );
  }
}