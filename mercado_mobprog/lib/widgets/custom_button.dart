import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import '../constants.dart';
import 'custom_text.dart';

// Reusable button supporting the three button types used by the profile UI.
// Unknown button types safely fall back to an elevated button.

class CustomButton extends StatelessWidget {
  const CustomButton({
    super.key,
    this.buttonType = 'elevated',
    required this.buttonName,
    this.fontColor = AppColors.surface,
    required this.onPressed,
    this.outlineColor = AppColors.primary,
  });

  final String buttonType;
  final String buttonName;
  final Color fontColor;
  final VoidCallback? onPressed;
  final Color outlineColor;

  ButtonStyle get _baseStyle => ButtonStyle(
    minimumSize: WidgetStatePropertyAll(
      Size(AppDimensions.minTouchTarget.w, AppDimensions.minTouchTarget.h),
    ),
    padding: WidgetStatePropertyAll(
      EdgeInsets.symmetric(
        horizontal: AppSpacing.xl.w,
        vertical: AppSpacing.sm.h,
      ),
    ),
    shape: WidgetStatePropertyAll(
      RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(AppRadius.input.r),
      ),
    ),
  );

  Widget get _label => CustomText(
    text: buttonName,
    fontSize: 13,
    fontWeight: FontWeight.w700,
    color: fontColor,
  );

  @override
  Widget build(BuildContext context) {
    switch (buttonType.toLowerCase()) {
      case 'outlined':
        return OutlinedButton(
          onPressed: onPressed,
          style: _baseStyle.copyWith(
            side: WidgetStatePropertyAll(BorderSide(color: outlineColor)),
          ),
          child: _label,
        );
      case 'text':
        return TextButton(
          onPressed: onPressed,
          style: _baseStyle,
          child: _label,
        );
      default:
        return ElevatedButton(
          onPressed: onPressed,
          style: _baseStyle.copyWith(
            backgroundColor: const WidgetStatePropertyAll(AppColors.primary),
            foregroundColor: const WidgetStatePropertyAll(AppColors.surface),
          ),
          child: _label,
        );
    }
  }
}
