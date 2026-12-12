import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

// Centralized design tokens keep the app visually consistent.

class AppColors {
  AppColors._();

  // Primary and accent colors give Mercado Connect its own identity.
  static const Color primary = Color(0xFF6C4AB6);
  static const Color primaryDark = Color(0xFF4E318D);
  static const Color secondary = Color(0xFFE76F9A);
  static const Color background = Color(0xFFF8F5FC);
  static const Color surface = Colors.white;
  static const Color primaryText = Color(0xFF24212B);
  static const Color secondaryText = Color(0xFF77717F);
  static const Color divider = Color(0xFFE9E3F1);
  static const Color border = Color(0xFFDCD3E8);
  static const Color success = Color(0xFF2E9D70);
  static const Color error = Color(0xFFCA4D5B);

  // Compatibility aliases retained for existing Lab 1A widgets.
  static const Color facebookBlue = primary;
  static const Color white = surface;
  static const Color black = primaryText;
  static const Color grey = secondaryText;
  static const Color lightGrey = Color(0xFFF1ECF8);
}

class AppSpacing {
  AppSpacing._();

  static const double xs = 4;
  static const double sm = 8;
  static const double md = 12;
  static const double lg = 16;
  static const double xl = 20;
  static const double xxl = 24;
  static const double xxxl = 32;
}

class AppRadius {
  AppRadius._();

  static const double small = 8;
  static const double input = 12;
  static const double card = 16;
  static const double large = 20;
}

class AppTypography {
  AppTypography._();

  static TextStyle get screenTitle => TextStyle(
    fontSize: 24.sp,
    fontWeight: FontWeight.w700,
    height: 1.2,
    color: AppColors.primaryText,
  );

  static TextStyle get sectionTitle => TextStyle(
    fontSize: 19.sp,
    fontWeight: FontWeight.w700,
    height: 1.25,
    color: AppColors.primaryText,
  );

  static TextStyle get userName => TextStyle(
    fontSize: 15.sp,
    fontWeight: FontWeight.w700,
    height: 1.25,
    color: AppColors.primaryText,
  );

  static TextStyle get body => TextStyle(
    fontSize: 14.sp,
    fontWeight: FontWeight.w400,
    height: 1.4,
    color: AppColors.primaryText,
  );

  static TextStyle get secondary => TextStyle(
    fontSize: 12.sp,
    fontWeight: FontWeight.w400,
    height: 1.35,
    color: AppColors.secondaryText,
  );

  static TextStyle get action => TextStyle(
    fontSize: 13.sp,
    fontWeight: FontWeight.w600,
    height: 1.2,
    color: AppColors.secondaryText,
  );
}

class AppDimensions {
  AppDimensions._();

  static const double minTouchTarget = 44;
  static const double avatar = 44;
  static const double notificationAvatar = 42;
  static const double postImageHeight = 220;
  static const double appBarHeight = 64;
}

class AppBorders {
  AppBorders._();

  static const BorderSide subtle = BorderSide(
    color: AppColors.border,
    width: 1,
  );

  static const BorderSide divider = BorderSide(
    color: AppColors.divider,
    width: 1,
  );
}
