import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:ivy/cors/themes/app_colors.dart';

class ToastUtil {
  static void showCustomToast({required String msg, Color? bgColor, required BuildContext context}) {
    // Show a custom toast with Overlay
    final overlay = Overlay.of(context);
    final overlayEntry = OverlayEntry(
      builder: (context) => Center(
        child: Positioned(
          bottom: 75.0, // Adjust the position of the toast
          child: Material(
            color: Colors.transparent,
            child: Container(
              padding: EdgeInsets.symmetric(vertical: 8.0, horizontal: 12.0),
              decoration: BoxDecoration(
                color: Colors.white, // Background color of the toast
                borderRadius: BorderRadius.circular(45.r), // Border radius for rounded corners
                border: Border.all(
                  color: AppColors.primary, // Border color
                  width: 2.0, // Border width
                ),
              ),
              child: Text(
                msg,
                style: TextStyle(
                  color: bgColor != null ? Color(0xff21603E) : Colors.white,
                  fontSize: 16.0,
                  fontWeight: FontWeight.w600,
                ),
              ),
            ),
          ),
        ),
      ),
    );

    // Insert the custom toast into the overlay
    overlay.insert(overlayEntry);

    // Remove the toast after 2 seconds
    Future.delayed(Duration(seconds: 3), () {
      overlayEntry.remove();
    });
  }
}
