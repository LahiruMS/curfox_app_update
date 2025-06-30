import 'package:curfox/helpers/colors.dart';
import 'package:flutter/material.dart';
import 'package:awesome_dialog/awesome_dialog.dart';
import 'package:lottie/lottie.dart';

Future showCoolAlert(BuildContext context, bool success, String alertMessage, {autoCloseDuration = 1900}) async {
  await AwesomeDialog(
    context: context,
    dialogType: DialogType.noHeader,
    animType: AnimType.scale,
    title: '',
    autoHide: Duration(milliseconds: success ? autoCloseDuration : 1800),
    dialogBackgroundColor: Colors.transparent,
    barrierColor: Colors.black.withOpacity(0.5),
    // Custom body to use your Lottie animations
    body: Container(
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(20),
      ),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          // Custom Lottie animation
          Lottie.asset(
            "assets/animations/${success ? "success" : "error"}.json",
            height: success ? 140.0 : 120.0,
            repeat: false,
          ),
          const SizedBox(height: 16),
          Text(
            alertMessage,
            style: const TextStyle(
              fontSize: 16,
              fontWeight: FontWeight.w500,
            ),
            textAlign: TextAlign.center,
          ),
          const SizedBox(height: 20),
        ],
      ),
    ),
    // Hide default buttons since we're auto-closing
    btnOkOnPress: () {},
    btnCancelOnPress: () {},
    showCloseIcon: false,
    dismissOnTouchOutside: false,
    dismissOnBackKeyPress: false,
  ).show();
}

Future showConfirmDialog(BuildContext context, Function onConfirm) async {
  await AwesomeDialog(
    context: context,
    dialogType: DialogType.noHeader,
    animType: AnimType.scale,
    title: '',
    dialogBackgroundColor: Colors.transparent,
    barrierColor: Colors.black.withOpacity(0.5),
    // Custom body to use your Lottie animation
    body: Container(
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(20),
      ),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          // Custom Lottie animation
          Lottie.asset(
            "assets/animations/question.json",
            height: 150.0,
            repeat: true,
          ),
          const SizedBox(height: 16),
          const Text(
            'Are You Sure?',
            style: TextStyle(
              fontSize: 16,
              fontWeight: FontWeight.w500,
            ),
            textAlign: TextAlign.center,
          ),
          const SizedBox(height: 30),
          // Custom buttons
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceEvenly,
            children: [
              Expanded(
                child: ElevatedButton(
                  onPressed: () {
                    Navigator.of(context).pop();
                  },
                  style: ElevatedButton.styleFrom(
                    backgroundColor: Colors.grey,
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(10),
                    ),
                  ),
                  child: const Text(
                    'Cancel',
                    style: TextStyle(color: Colors.white),
                  ),
                ),
              ),
              const SizedBox(width: 16),
              Expanded(
                child: ElevatedButton(
                  onPressed: () {
                    Navigator.of(context).pop();
                    onConfirm();
                  },
                  style: ElevatedButton.styleFrom(
                    backgroundColor: AppColors.primary,
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(10),
                    ),
                  ),
                  child: const Text(
                    'Yes',
                    style: TextStyle(color: Colors.white),
                  ),
                ),
              ),
            ],
          ),
        ],
      ),
    ),
    // Hide default buttons since we're using custom ones
    btnOkOnPress: () {},
    btnCancelOnPress: () {},
    showCloseIcon: false,
    dismissOnTouchOutside: false,
    dismissOnBackKeyPress: true,
  ).show();
}