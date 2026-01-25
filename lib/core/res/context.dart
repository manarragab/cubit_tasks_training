import 'package:flutter/material.dart';
import 'package:flutter_app/features/shared/widgets/loading_widget.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:pull_to_refresh/pull_to_refresh.dart';

import 'configuration/color.dart';
import 'generate_material_color.dart';
class TContext {
  BuildContext context; 
  TContext(this.context);
  CustomFooter get customFooter => CustomFooter(
        builder: (BuildContext context, LoadStatus? mode) {
          Widget body;
          switch (mode) {
            case LoadStatus.idle:
              body = const Text("Pull up to load more");
              break;
            case LoadStatus.loading:
              body = const LoadingWidget();
              break;
            case LoadStatus.failed:
              body = const Text("Load Failed! Click retry!");
              break;
            case LoadStatus.canLoading:
              body = const Text("Release to load more");
              break;
            default:
              body = const Text("No more data");
          }

          return SizedBox(
            height: 55.0,
            child: Center(child: body),
          );
        },
      );

  static ThemeData getThemeData() {
    return ThemeData(
        primarySwatch: generateMaterialColor(CustomColors.primary),
        canvasColor: Colors.transparent,
        primaryColor: CustomColors.primary,
        scaffoldBackgroundColor: CustomColors.backgroundScaffold,
        dividerColor: CustomColors.white,
        focusColor: CustomColors.white,
        fontFamily: GoogleFonts.almarai().fontFamily,
        listTileTheme: ListTileThemeData(
            selectedColor: CustomColors.selectedTileColor,
            selectedTileColor: CustomColors.selectedTileColor)
        // appBarTheme: AppBarTheme(backgroundColor: Colors.black.withOpacity(0.7))
        );
  }

  double getHeight() {
    return MediaQuery.of(context).size.height;
  }

  double getWidth() {
    return MediaQuery.of(context).size.width;
  }

  ThemeData getTheme() {
    return Theme.of(context);
  }

  Size get getSize => MediaQuery.of(context).size;
}
