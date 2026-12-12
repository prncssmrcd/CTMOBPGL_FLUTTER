import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import '../constants.dart';
import 'custom_text.dart';

// Reusable widget for one notification item.
// Each notification displays the person's name, the post label,
// and a short description of what happened.

class NotificationWidget extends StatelessWidget {
  const NotificationWidget({
    super.key,
    required this.name,
    required this.post,
    required this.description,
    this.avatarAsset,
  });

  final String name;
  final String post;
  final String description;
  final String? avatarAsset;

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
            CircleAvatar(
              radius: AppDimensions.notificationAvatar.r / 2,
              backgroundColor: AppColors.primary,
              backgroundImage: avatarAsset == null
                  ? null
                  : AssetImage(avatarAsset!),
              child: avatarAsset == null
                  ? CustomText(
                      text: name.isEmpty
                          ? '?'
                          : name.substring(0, 1).toUpperCase(),
                      color: AppColors.white,
                      fontWeight: FontWeight.bold,
                    )
                  : null,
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
                    color: AppColors.grey,
                    height: 1.35,
                  ),
                ],
              ),
            ),
            Padding(
              padding: EdgeInsets.only(left: AppSpacing.sm.w),
              child: Icon(
                Icons.notifications_none,
                color: AppColors.secondary,
                size: 22.r,
              ),
            ),
          ],
        ),
      ),
    );
  }
}
