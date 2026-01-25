import 'package:flutter/material.dart';
import 'package:flutter_app/core/res/common-widgets/custm_button.dart';
import 'package:flutter_svg/svg.dart';
import '../configuration/fonts.dart';

class TDialog {
  static Future<bool?> showErrorDialog({
    String? title,
    String? image,
    String? mainButtonTitle,
    required void Function() onTap,
    bool showCancelButton = false,
    required BuildContext context,
  }) {
    return showCustomDialog(
      context: context,
      title: title ?? "Error Occurred",
      imagePath: image ?? "assets/images/icoSad.png",
      onMainTap: onTap,
      mainButtonTitle: mainButtonTitle ?? "OK",
      showCancelButton: showCancelButton,
    );
  }

  static Future<bool?> showSuccessDialog({
    String? title,
    String? mainButtonTitle,
    required void Function() onTap,
    bool showCancelButton = false,
    required BuildContext context,
  }) {
    return showCustomDialog(
      context: context,
      title: title ?? "Success",
      imagePath: "assets/images/icoSuccess.png",
      onMainTap: onTap,
      mainButtonTitle: mainButtonTitle ?? "Go to Main Page",
      showCancelButton: showCancelButton,
    );
  }

  static Future<bool?> showLogOutDialog({
    required BuildContext context,
    required void Function() onLogout,
  }) {
    return showCustomDialog(
      context: context,
      title: "Are you sure you want to logout?",
      imagePath: "assets/images/logoutd.png",
      onMainTap: onLogout,
      mainButtonTitle: "Logout",
      showCancelButton: true,
    );
  }

  static Future<bool?> showCustomDialog({
    required BuildContext context,
    required String title,
    required String imagePath,
    required void Function() onMainTap,
    required String mainButtonTitle,
    double height = 350,
    double width = 382,
    bool showCancelButton = false,
  }) {
    return showDialog<bool>(
      context: context,
      barrierDismissible: true,
      builder: (context) => AlertDialog(
        backgroundColor: Colors.white,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(5),
        ),
        insetPadding: const EdgeInsets.symmetric(horizontal: 20),
        content: SizedBox(
          height: showCancelButton ? height : height - 50,
          width: width,
          child: Column(
            children: [
              const SizedBox(height: 32),
              ImageDialog(title, imagePath),
              MainButton(
                title: mainButtonTitle,
                onPressed: () {
                  onMainTap();
                  Navigator.pop(context, true);
                },
              ),
              if (showCancelButton)
                const SizedBox(height: 7),
              if (showCancelButton)
                MainButton(
                  title: "Cancel",
                  onPressed: () {
                    Navigator.pop(context, false);
                  },
                  backgroundColor: Colors.white,
                  textColor: Colors.blue,
                ),
            ],
          ),
        ),
      ),
    );
  }

  static Future<bool?> warningDialog({
    required BuildContext context,
    required void Function() onConfirm,
  }) async {
    return showCustomDialog(
      context: context,
      title: 'Are you sure you want to remove product?',
      imagePath: "assets/svg/full_logo.svg",
      onMainTap: onConfirm,
      mainButtonTitle: "Confirm",
      showCancelButton: true,
    );
  }

  static void showBarcodeDialog(BuildContext context, String image) {
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        backgroundColor: Colors.white,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(10.0),
        ),
        insetPadding: const EdgeInsets.symmetric(horizontal: 10),
        content: Image.network(image, height: 200),
      ),
    );
  }

  static Future<bool?> showConfirmDialog(BuildContext context) async {
    return showDialog<bool>(
      context: context,
      builder: (context) => AlertDialog(
        backgroundColor: Colors.white,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(10),
        ),
        title: const Text("Confirm"),
        content: const Text("Are you sure?"),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context, true),
            child: const Text("Yes"),
          ),
          TextButton(
            onPressed: () => Navigator.pop(context, false),
            child: const Text("No"),
          ),
        ],
      ),
    );
  }
}

class ImageDialog extends StatelessWidget {
  final String title;
  final String imagePath;

  const ImageDialog(this.title, this.imagePath, {Key? key})
      : super(key: key);

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      height: 195,
      child: Column(
        children: [
          SizedBox(
            height: imagePath.contains('.svg') ? 101 : 120,
            width: imagePath.contains('.svg') ? 103 : 200,
            child: imagePath.contains('.svg')
                ? SvgPicture.asset(imagePath)
                : Image.asset(
                    imagePath,
                    fit: BoxFit.contain,
                  ),
          ),
          const SizedBox(height: 19),
          Text(
            title,
            style: TFonts.inter(
              color: Colors.black,
              fontWeight: FontWeight.bold,
              fontSize: 20,
            ),
            textAlign: TextAlign.center,
          ),
        ],
      ),
    );
  }
}
