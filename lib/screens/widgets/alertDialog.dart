// import 'package:curfox/helpers/colors.dart';
// import 'package:flutter/material.dart';
// import 'package:awesome_dialog/awesome_dialog.dart';
// import 'package:lottie/lottie.dart';

// Future showCoolAlert(BuildContext context, bool success, String alertMessage, {autoCloseDuration = 1900}) async {
//   await AwesomeDialog(
//     context: context,
//     dialogType: DialogType.noHeader,
//     animType: AnimType.scale,
//     title: '',
//     autoHide: Duration(milliseconds: success ? autoCloseDuration : 1800),
//     dialogBackgroundColor: Colors.transparent,
//     barrierColor: Colors.black.withOpacity(0.5),
//     // Custom body to use your Lottie animations
//     body: Container(
//       padding: const EdgeInsets.all(20),
//       decoration: BoxDecoration(
//         color: Colors.white,
//         borderRadius: BorderRadius.circular(20),
//       ),
//       child: Column(
//         mainAxisSize: MainAxisSize.min,
//         children: [
//           // Custom Lottie animation
//           Lottie.asset(
//             "assets/animations/${success ? "success" : "error"}.json",
//             height: success ? 140.0 : 120.0,
//             repeat: false,
//           ),
//           const SizedBox(height: 16),
//           Text(
//             alertMessage,
//             style: const TextStyle(
//               fontSize: 16,
//               fontWeight: FontWeight.w500,
//             ),
//             textAlign: TextAlign.center,
//           ),
//           const SizedBox(height: 20),
//         ],
//       ),
//     ),
//     // Hide default buttons since we're auto-closing
//     btnOkOnPress: () {},
//     btnCancelOnPress: () {},
//     showCloseIcon: false,
//     dismissOnTouchOutside: false,
//     dismissOnBackKeyPress: false,
//   ).show();
// }

// Future showConfirmDialog(BuildContext context, Function onConfirm) async {
//   await AwesomeDialog(
//     context: context,
//     dialogType: DialogType.noHeader,
//     animType: AnimType.scale,
//     title: '',
//     dialogBackgroundColor: Colors.transparent,
//     barrierColor: Colors.black.withOpacity(0.5),
//     // Custom body to use your Lottie animation
//     body: Container(
//       padding: const EdgeInsets.all(20),
//       decoration: BoxDecoration(
//         color: Colors.white,
//         borderRadius: BorderRadius.circular(20),
//       ),
//       child: Column(
//         mainAxisSize: MainAxisSize.min,
//         children: [
//           // Custom Lottie animation
//           Lottie.asset(
//             "assets/animations/question.json",
//             height: 150.0,
//             repeat: true,
//           ),
//           const SizedBox(height: 16),
//           const Text(
//             'Are You Sure?',
//             style: TextStyle(
//               fontSize: 16,
//               fontWeight: FontWeight.w500,
//             ),
//             textAlign: TextAlign.center,
//           ),
//           const SizedBox(height: 30),
//           // Custom buttons
//           Row(
//             mainAxisAlignment: MainAxisAlignment.spaceEvenly,
//             children: [
//               Expanded(
//                 child: ElevatedButton(
//                   onPressed: () {
//                     Navigator.of(context).pop();
//                   },
//                   style: ElevatedButton.styleFrom(
//                     backgroundColor: Colors.grey,
//                     shape: RoundedRectangleBorder(
//                       borderRadius: BorderRadius.circular(10),
//                     ),
//                   ),
//                   child: const Text(
//                     'Cancel',
//                     style: TextStyle(color: Colors.white),
//                   ),
//                 ),
//               ),
//               const SizedBox(width: 16),
//               Expanded(
//                 child: ElevatedButton(
//                   onPressed: () {
//                     Navigator.of(context).pop();
//                     onConfirm();
//                   },
//                   style: ElevatedButton.styleFrom(
//                     backgroundColor: AppColors.primary,
//                     shape: RoundedRectangleBorder(
//                       borderRadius: BorderRadius.circular(10),
//                     ),
//                   ),
//                   child: const Text(
//                     'Yes',
//                     style: TextStyle(color: Colors.white),
//                   ),
//                 ),
//               ),
//             ],
//           ),
//         ],
//       ),
//     ),
//     // Hide default buttons since we're using custom ones
//     btnOkOnPress: () {},
//     btnCancelOnPress: () {},
//     showCloseIcon: false,
//     dismissOnTouchOutside: false,
//     dismissOnBackKeyPress: true,
//   ).show();
// }
// import 'package:curfox/helpers/colors.dart';
// import 'package:flutter/material.dart';
// import 'package:awesome_dialog/awesome_dialog.dart';

// Future showCoolAlert(BuildContext context, bool success, String alertMessage, {autoCloseDuration = 1900}) async {
//   await AwesomeDialog(
//     context: context,
//     dialogType: DialogType.noHeader,
//     animType: AnimType.scale,
//     autoHide: Duration(milliseconds: success ? autoCloseDuration : 1800),
//     dismissOnTouchOutside: false,
//     dismissOnBackKeyPress: false,
//     showCloseIcon: false,
//     body: Container(
//       padding: const EdgeInsets.all(40),
//       child: Column(
//         mainAxisSize: MainAxisSize.min,
//         children: [
//           // Custom icon with background circle
//           Container(
//             width: 120,
//             height: 120,
//             decoration: BoxDecoration(
//               color: success ? Colors.blue.withOpacity(0.1) : Colors.red.withOpacity(0.1),
//               shape: BoxShape.circle,
//             ),
//             child: Container(
//               margin: const EdgeInsets.all(20),
//               decoration: BoxDecoration(
//                 color: success ? Colors.blue : Colors.red,
//                 shape: BoxShape.circle,
//               ),
//               child: Icon(
//                 success ? Icons.check : Icons.close,
//                 color: Colors.white,
//                 size: 40,
//               ),
//             ),
//           ),
//           const SizedBox(height: 30),
//           Text(
//             alertMessage,
//             style: const TextStyle(
//               fontSize: 18,
//               fontWeight: FontWeight.w600,
//               color: Colors.black87,
//             ),
//             textAlign: TextAlign.center,
//           ),
//         ],
//       ),
//     ),
//   ).show();
// }

// Future showConfirmDialog(BuildContext context, Function onConfirm) async {
//   await AwesomeDialog(
//     context: context,
//     dialogType: DialogType.question,
//     animType: AnimType.scale,
//     title: '',
//     desc: 'Are You Sure?',
//     btnOkText: 'Yes',
//     btnOkColor: AppColors.primary,
//     btnOkOnPress: () {
//       onConfirm();
//     },
//     btnCancelOnPress: () {},
//     dismissOnTouchOutside: false,
//     dismissOnBackKeyPress: true,
//   ).show();
// }

// import 'package:curfox/helpers/colors.dart';
// import 'package:flutter/material.dart';
// import 'package:awesome_dialog/awesome_dialog.dart';

// Future showCoolAlert(BuildContext context, bool success, String alertMessage, {autoCloseDuration = 1900}) async {
//   await AwesomeDialog(
//     context: context,
//     dialogType: DialogType.noHeader,
//     animType: AnimType.scale,
//     autoHide: Duration(milliseconds: success ? autoCloseDuration : 1800),
//     dismissOnTouchOutside: false,
//     dismissOnBackKeyPress: false,
//     showCloseIcon: false,
//     body: Container(
//       padding: const EdgeInsets.all(40),
//       child: Column(
//         mainAxisSize: MainAxisSize.min,
//         children: [
//           // Animated icon
//           AnimatedIconWidget(
//             success: success,
//             duration: const Duration(milliseconds: 800),
//           ),
//           const SizedBox(height: 30),
//           Text(
//             alertMessage,
//             style: const TextStyle(
//               fontSize: 18,
//               fontWeight: FontWeight.w600,
//               color: Colors.black87,
//             ),
//             textAlign: TextAlign.center,
//           ),
//         ],
//       ),
//     ),
//   ).show();
// }

// class AnimatedIconWidget extends StatefulWidget {
//   final bool success;
//   final Duration duration;

//   const AnimatedIconWidget({
//     Key? key,
//     required this.success,
//     required this.duration,
//   }) : super(key: key);

//   @override
//   State<AnimatedIconWidget> createState() => _AnimatedIconWidgetState();
// }

// class _AnimatedIconWidgetState extends State<AnimatedIconWidget>
//     with TickerProviderStateMixin {
//   late AnimationController _controller;
//   late Animation<double> _scaleAnimation;
//   late Animation<double> _opacityAnimation;
//   bool _showIcon = false;

//   @override
//   void initState() {
//     super.initState();
//     _controller = AnimationController(
//       duration: widget.duration,
//       vsync: this,
//     );

//     _scaleAnimation = Tween<double>(
//       begin: 0.0,
//       end: 1.0,
//     ).animate(CurvedAnimation(
//       parent: _controller,
//       curve: const Interval(0.5, 1.0, curve: Curves.elasticOut),
//     ));

//     _opacityAnimation = Tween<double>(
//       begin: 0.0,
//       end: 1.0,
//     ).animate(CurvedAnimation(
//       parent: _controller,
//       curve: const Interval(0.3, 0.8, curve: Curves.easeInOut),
//     ));

//     // Start animation sequence
//     _startAnimation();
//   }

//   void _startAnimation() async {
//     // Show loading state first
//     await Future.delayed(const Duration(milliseconds: 500));
    
//     // Show background circle
//     setState(() {
//       _showIcon = true;
//     });
    
//     // Start icon animation
//     _controller.forward();
//   }

//   @override
//   void dispose() {
//     _controller.dispose();
//     super.dispose();
//   }

//   @override
//   Widget build(BuildContext context) {
//     return SizedBox(
//       width: 120,
//       height: 120,
//       child: Stack(
//         alignment: Alignment.center,
//         children: [
//           // Loading circle (initially shown)
//           if (!_showIcon)
//             Container(
//               width: 80,
//               height: 80,
//               decoration: BoxDecoration(
//                 color: widget.success ? Colors.blue : Colors.red,
//                 shape: BoxShape.circle,
//               ),
//             ),
          
//           // Success/Error state with animation
//           if (_showIcon)
//             AnimatedBuilder(
//               animation: _controller,
//               builder: (context, child) {
//                 return Opacity(
//                   opacity: _opacityAnimation.value,
//                   child: Container(
//                     width: 120,
//                     height: 120,
//                     decoration: BoxDecoration(
//                       color: widget.success 
//                           ? Colors.blue.withOpacity(0.1) 
//                           : Colors.red.withOpacity(0.1),
//                       shape: BoxShape.circle,
//                     ),
//                     child: Transform.scale(
//                       scale: _scaleAnimation.value,
//                       child: Container(
//                         margin: const EdgeInsets.all(20),
//                         decoration: BoxDecoration(
//                           color: widget.success ? Colors.blue : Colors.red,
//                           shape: BoxShape.circle,
//                         ),
//                         child: Icon(
//                           widget.success ? Icons.check : Icons.close,
//                           color: Colors.white,
//                           size: 40,
//                         ),
//                       ),
//                     ),
//                   ),
//                 );
//               },
//             ),
//         ],
//       ),
//     );
//   }
// }

// Future showConfirmDialog(BuildContext context, Function onConfirm) async {
//   await AwesomeDialog(
//     context: context,
//     dialogType: DialogType.question,
//     animType: AnimType.scale,
//     title: '',
//     desc: 'Are You Sure?',
//     btnOkText: 'Yes',
//     btnOkColor: AppColors.primary,
//     btnOkOnPress: () {
//       onConfirm();
//     },
//     btnCancelOnPress: () {},
//     dismissOnTouchOutside: false,
//     dismissOnBackKeyPress: true,
//   ).show();
// }

import 'package:curfox/helpers/colors.dart';
import 'package:flutter/material.dart';
import 'package:awesome_dialog/awesome_dialog.dart';

Future showCoolAlert(BuildContext context, bool success, String alertMessage, {autoCloseDuration = 1900}) async {
  await AwesomeDialog(
    context: context,
    dialogType: DialogType.noHeader,
    animType: AnimType.scale,
    autoHide: Duration(milliseconds: success ? autoCloseDuration : 1800),
    dismissOnTouchOutside: false,
    dismissOnBackKeyPress: false,
    showCloseIcon: false,
    body: _AnimatedSuccessIcon(
      success: success,
      alertMessage: alertMessage,
    ),
  ).show();
}

class _AnimatedSuccessIcon extends StatefulWidget {
  final bool success;
  final String alertMessage;

  const _AnimatedSuccessIcon({
    required this.success,
    required this.alertMessage,
  });

  @override
  State<_AnimatedSuccessIcon> createState() => _AnimatedSuccessIconState();
}

class _AnimatedSuccessIconState extends State<_AnimatedSuccessIcon>
    with TickerProviderStateMixin {
  late AnimationController _backgroundController;
  late AnimationController _checkController;
  late Animation<double> _backgroundAnimation;
  late Animation<double> _checkAnimation;

  @override
  void initState() {
    super.initState();
    
    // Background animation controller
    _backgroundController = AnimationController(
      duration: const Duration(milliseconds: 600),
      vsync: this,
    );
    
    // Check/icon animation controller
    _checkController = AnimationController(
      duration: const Duration(milliseconds: 400),
      vsync: this,
    );
    
    // Background fade animation
    _backgroundAnimation = Tween<double>(
      begin: 0.0,
      end: 1.0,
    ).animate(CurvedAnimation(
      parent: _backgroundController,
      curve: Curves.easeInOut,
    ));
    
    // Check scale animation
    _checkAnimation = Tween<double>(
      begin: 0.0,
      end: 1.0,
    ).animate(CurvedAnimation(
      parent: _checkController,
      curve: Curves.elasticOut,
    ));
    
    // Start animations with delay
    Future.delayed(const Duration(milliseconds: 300), () {
      _backgroundController.forward();
    });
    
    Future.delayed(const Duration(milliseconds: 700), () {
      _checkController.forward();
    });
  }

  @override
  void dispose() {
    _backgroundController.dispose();
    _checkController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(40),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          // Animated icon with background circle
          AnimatedBuilder(
            animation: Listenable.merge([_backgroundAnimation, _checkAnimation]),
            builder: (context, child) {
              return Container(
                width: 120,
                height: 120,
                decoration: BoxDecoration(
                  color: widget.success 
                      ? Colors.blue.withOpacity(0.1 * _backgroundAnimation.value)
                      : Colors.red.withOpacity(0.1 * _backgroundAnimation.value),
                  shape: BoxShape.circle,
                ),
                child: Container(
                  margin: const EdgeInsets.all(20),
                  decoration: BoxDecoration(
                    color: widget.success ? Colors.blue : Colors.red,
                    shape: BoxShape.circle,
                  ),
                  child: Transform.scale(
                    scale: _checkAnimation.value,
                    child: Icon(
                      widget.success ? Icons.check : Icons.close,
                      color: Colors.white,
                      size: 40,
                    ),
                  ),
                ),
              );
            },
          ),
          const SizedBox(height: 30),
          Text(
            widget.alertMessage,
            style: const TextStyle(
              fontSize: 18,
              fontWeight: FontWeight.w600,
              color: Colors.black87,
            ),
            textAlign: TextAlign.center,
          ),
        ],
      ),
    );
  }
}

Future showConfirmDialog(BuildContext context, Function onConfirm) async {
  await AwesomeDialog(
    context: context,
    dialogType: DialogType.question,
    animType: AnimType.scale,
    title: '',
    desc: 'Are You Sure?',
    btnOkText: 'Yes',
    btnOkColor: AppColors.primary,
    btnOkOnPress: () {
      onConfirm();
    },
    btnCancelOnPress: () {},
    dismissOnTouchOutside: false,
    dismissOnBackKeyPress: true,
  ).show();
}