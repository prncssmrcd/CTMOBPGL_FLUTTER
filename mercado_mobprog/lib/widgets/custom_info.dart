import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import '../constants.dart';
import 'adaptive_image.dart';
import 'custom_text.dart';

// Reusable information item for notifications and the Profile About tab.
// It accepts either a local asset, a network image, or an icon fallback.

class CustomInformation extends StatelessWidget {
  const CustomInformation({
    super.key,
    required this.name,
    required this.post,
    required this.description,
    this.imageAsset,
    this.imageUrl,
    this.icon,
  });

  final String name;
  final String post;
  final String description;
  final String? imageAsset;
  final String? imageUrl;
  final Widget? icon;

  @override
  Widget build(BuildContext context) {
    return Card(
      margin: EdgeInsets.zero,
      color: AppColors.surface,
      elevation: 0,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(AppRadius.card.r),
        side: AppBorders.subtle,
      ),
      child: Padding(
        padding: EdgeInsets.all(AppSpacing.md.w),
        child: Row(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            SizedBox(
              width: AppDimensions.notificationAvatar.w,
              height: AppDimensions.notificationAvatar.h,
              child:
                  (imageAsset?.trim().isNotEmpty ?? false) ||
                      (imageUrl?.trim().isNotEmpty ?? false)
                  ? ClipOval(
                      child: AdaptiveImage(
                        assetPath: imageAsset,
                        networkUrl: imageUrl,
                        fallbackIcon: Icons.info_outline,
                      ),
                    )
                  : CircleAvatar(
                      backgroundColor: AppColors.lightGrey,
                      child:
                          icon ??
                          const Icon(
                            Icons.info_outline,
                            color: AppColors.primary,
                          ),
                    ),
            ),
            SizedBox(width: AppSpacing.md.w),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  CustomText(
                    text: name,
                    fontSize: 15,
                    fontWeight: FontWeight.w700,
                  ),
                  SizedBox(height: AppSpacing.xs.h),
                  CustomText(
                    text: 'Posted: $post',
                    fontSize: 13,
                    color: AppColors.primary,
                  ),
                  SizedBox(height: AppSpacing.xs.h),
                  CustomText(
                    text: description,
                    fontSize: 13,
                    color: AppColors.secondaryText,
                    height: 1.35,
                  ),
                ],
              ),
            ),
            Padding(
              padding: EdgeInsets.only(left: AppSpacing.sm.w),
              child: Icon(
                Icons.chevron_right,
                color: AppColors.secondaryText,
                size: 22.r,
              ),
            ),
          ],
        ),
      ),
    );
  }
}
