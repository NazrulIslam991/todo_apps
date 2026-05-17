import 'dart:ui';

import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import '../../core/resources/constant/color_manager.dart';

void showCustomDialog({
  required BuildContext context,
  String title = "Title",
  String subtitle = "",
  String? imageAsset,
  String? logo,
  String primaryBtnText = "Confirm",
  String secondaryBtnText = "Cancel",
  bool isButtonStacked = false,
  VoidCallback? onPrimaryPressed,
  VoidCallback? onSecondaryPressed,
  Color backgroundColor = Colors.white,
}) {
  showDialog(
    context: context,
    barrierDismissible: true,
    builder: (context) {
      return BackdropFilter(
        filter: ImageFilter.blur(sigmaX: 5, sigmaY: 5),
        child: Dialog(
          backgroundColor: backgroundColor,
          elevation: 0,
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(24.r),
          ),
          child: Padding(
            padding: EdgeInsets.symmetric(vertical: 30.h, horizontal: 20.w),
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                /// --- Images & Logos ---
                if (imageAsset != null)
                  Image.asset(imageAsset, height: 90.h, fit: BoxFit.contain),
                if (logo != null) Image.asset(logo, height: 40.h),

                SizedBox(height: 20.h),

                /// --- Text Content ---
                Text(
                  title,
                  textAlign: TextAlign.center,
                  style: TextStyle(
                    fontSize: 20.sp,
                    fontWeight: FontWeight.bold,
                  ),
                ),
                if (subtitle.isNotEmpty) ...[
                  SizedBox(height: 10.h),
                  Text(
                    subtitle,
                    textAlign: TextAlign.center,
                    style: TextStyle(fontSize: 14.sp, color: Colors.grey),
                  ),
                ],

                SizedBox(height: 25.h),

                /// --- Action Buttons ---
                if (isButtonStacked)
                  // Option A: Buttons in a Column (One above another)
                  Column(
                    children: [
                      _buildButton(
                        context,
                        primaryBtnText,
                        onPrimaryPressed,
                        isPrimary: true,
                      ),
                      SizedBox(height: 10.h),
                      _buildButton(
                        context,
                        secondaryBtnText,
                        onSecondaryPressed,
                        isPrimary: false,
                      ),
                    ],
                  )
                else
                  // Option B: Buttons in a Row (Side by side)
                  Row(
                    children: [
                      Expanded(
                        child: _buildButton(
                          context,
                          secondaryBtnText,
                          onSecondaryPressed,
                          isPrimary: false,
                        ),
                      ),
                      SizedBox(width: 12.w),
                      Expanded(
                        child: _buildButton(
                          context,
                          primaryBtnText,
                          onPrimaryPressed,
                          isPrimary: true,
                        ),
                      ),
                    ],
                  ),
              ],
            ),
          ),
        ),
      );
    },
  );
}

/// Helper Method to Build Dialog Buttons
Widget _buildButton(
  BuildContext context,
  String text,
  VoidCallback? onPressed, {
  required bool isPrimary,
}) {
  return SizedBox(
    height: 48.h,
    child: ElevatedButton(
      style: ElevatedButton.styleFrom(
        backgroundColor: isPrimary
            ? ColorManager.primary
            : ColorManager.mintMist,
        foregroundColor: isPrimary ? Colors.white : Colors.black,
        elevation: 0,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(12.r),
        ),
      ),
      onPressed: onPressed ?? () => Navigator.pop(context),
      child: Text(
        text,
        style: TextStyle(fontSize: 14.sp, fontWeight: FontWeight.w600),
      ),
    ),
  );
}
