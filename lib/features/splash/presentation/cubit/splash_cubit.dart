import 'package:flutter_app/features/splash/presentation/cubit/splash_state.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class SplashCubit extends Cubit<SplashState> {
  SplashCubit() : super(SplashInitial());


  List<String> txts = [
  "Welcome to Our App",
  "Discover New Features",
  "Get Started",
  ];

  List<int> nums=[
    1,2,3
  ];

Future<void> splashDots() async {
  while (true) {
    for (int i = 0; i < txts.length; i++) {
      await Future.delayed(const Duration(seconds: 1));
      emit(SplashFinished(i));
    }
  }
}

Future<void> firstSplash() async {
await Future.delayed(const Duration(seconds: 2));
emit( SplashNavigate());
}



}