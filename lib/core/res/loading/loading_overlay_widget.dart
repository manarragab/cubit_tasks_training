import 'package:bloc/bloc.dart';


import 'package:flutter/material.dart';
import 'package:flutter_app/core/res/configuration/color.dart';
import 'package:flutter_app/features/shared/widgets/loading_widget.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../configuration/fonts.dart';

enum LoadingType { show, hide, error, progress, loadingIcon }

class LoadingState {
  final LoadingType loadingType;
  final String progress;

  LoadingState({required this.loadingType, this.progress = ""});
}

class LoadingCubit extends Cubit<LoadingState> {
  LoadingCubit() : super(LoadingState(loadingType: LoadingType.hide));

  void show() => emit(LoadingState(loadingType: LoadingType.show));
  void hide() => emit(LoadingState(loadingType: LoadingType.hide));
  void error() => emit(LoadingState(loadingType: LoadingType.error));
  void progress(String p) =>
      emit(LoadingState(loadingType: LoadingType.progress, progress: p));
  void icon() => emit(LoadingState(loadingType: LoadingType.loadingIcon));
}


class TErrorWidget extends StatelessWidget {
  final VoidCallback? onTap;

  const TErrorWidget({Key? key, this.onTap}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: const [
          Icon(Icons.error, size: 50, color: Colors.red),
          SizedBox(height: 10),
          Text("Something went wrong"),
        ],
      ),
    );
  }
}


const String loadingID = 'loadingID';
const String loadingIconID = 'loadingIconID';

class LoadingOverLay extends StatelessWidget {
  LoadingOverLay({
    this.id = loadingID,
    required this.child,
    this.onLoad,
    Key? key,
    this.showLoadingOnly = false,
    this.loading,
  }) : super(key: key);

  final Widget child;
  final bool showLoadingOnly;
  final void Function()? onLoad;
  final String id;
  final Widget? loading;

  Widget getType(LoadingState state, BuildContext context) {
    switch (state.loadingType) {
      case LoadingType.show:
        return Container(
          alignment: Alignment.center,
          color: showLoadingOnly
              ? CustomColors.transparent
              : CustomColors.white.withOpacity(0.5),
          child: loading ?? const LoadingWidget(),
        );

      case LoadingType.hide:
        return showLoadingOnly ? child : Container();

      case LoadingType.error:
        return Container(
          alignment: Alignment.center,
          color: showLoadingOnly
              ? Colors.transparent
              : CustomColors.white.withOpacity(0.3),
          child: TErrorWidget(onTap: onLoad),
        );

      case LoadingType.progress:
        return Scaffold(
          body: Container(
            alignment: Alignment.center,
            color: showLoadingOnly
                ? CustomColors.white
                : CustomColors.white.withOpacity(0.5),
            child: Container(
              height: 100,
              width: 100,
              decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(10),
                color: Colors.brown.withOpacity(0.8),
              ),
              child: Column(
                mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                children: [
                  loading ?? const LoadingWidget(),
                  Text(
                    state.progress,
                    style: TFonts.inter(
                      color: CustomColors.white,
                      fontWeight: TFontWights.regular,
                      fontSize: TFontSizes.f16,
                    ),
                  ),
                ],
              ),
            ),
          ),
        );

      case LoadingType.loadingIcon:
        return loading ?? const LoadingWidget();
    }
  }

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<LoadingCubit, LoadingState>(
      buildWhen: (previous, current) => previous != current,
      builder: (context, state) {
        if (showLoadingOnly) {
          return getType(state, context);
        } else {
          return Stack(
            children: [
              child,
              getType(state, context),
            ],
          );
        }
      },
    );
  }
}
