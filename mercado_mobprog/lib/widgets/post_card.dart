import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import '../constants.dart';
import 'adaptive_image.dart';
import 'custom_text.dart';

// Reusable post component: avatar, author information, post text,
// optional image, engagement summary, actions, and comment input.
// The card is intentionally data-driven so NewsFeedScreen can reuse it
// for every post without duplicating the layout.

class PostCard extends StatelessWidget {
  const PostCard({
    super.key,
    required this.authorName,
    required this.date,
    required this.text,
    required this.likes,
    this.comments = 42,
    this.shares = 5,
    this.avatarAsset,
    this.avatarNetworkUrl,
    this.imageAsset,
    this.imageUrl,
    required this.onLike,
  });

  final String authorName;
  final String date;
  final String text;
  final int likes;
  final int comments;
  final int shares;
  final String? avatarAsset;
  final String? avatarNetworkUrl;
  final String? imageAsset;
  final String? imageUrl;
  final VoidCallback onLike;

  @override
  Widget build(BuildContext context) {
    return Card(
      margin: EdgeInsets.symmetric(
        horizontal: AppSpacing.lg.w,
        vertical: AppSpacing.sm.h,
      ),
      color: AppColors.surface,
      elevation: 0,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(AppRadius.card.r),
        side: AppBorders.subtle,
      ),
      clipBehavior: Clip.antiAlias,
      child: Padding(
        padding: EdgeInsets.all(AppSpacing.lg.w),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            _PostHeader(
              authorName: authorName,
              date: date,
              avatarAsset: avatarAsset,
              avatarNetworkUrl: avatarNetworkUrl,
            ),
            SizedBox(height: AppSpacing.md.h),
            CustomText(text: text, height: 1.4),
            // The image area is conditional. Posts without imageAsset do not
            // create an image widget or leave an empty image-sized gap.
            if (_hasPostImage) ...[
              SizedBox(height: AppSpacing.md.h),
              AdaptiveImage(
                assetPath: imageAsset,
                networkUrl: imageUrl,
                width: double.infinity,
                height: AppDimensions.postImageHeight.h,
                borderRadius: BorderRadius.circular(AppRadius.input.r),
              ),
            ],
            SizedBox(height: AppSpacing.md.h),
            _EngagementSummary(
              likes: likes,
              comments: comments,
              shares: shares,
            ),
            Padding(
              padding: EdgeInsets.symmetric(vertical: AppSpacing.sm.h),
              child: const Divider(height: 1),
            ),
            _PostActions(onLike: onLike),
            SizedBox(height: AppSpacing.md.h),
            const CommentInput(),
          ],
        ),
      ),
    );
  }

  bool get _hasPostImage =>
      (imageAsset?.trim().isNotEmpty ?? false) ||
      (imageUrl?.trim().isNotEmpty ?? false);
}

class _PostHeader extends StatelessWidget {
  const _PostHeader({
    required this.authorName,
    required this.date,
    this.avatarAsset,
    this.avatarNetworkUrl,
  });

  final String authorName;
  final String date;
  final String? avatarAsset;
  final String? avatarNetworkUrl;

  @override
  Widget build(BuildContext context) {
    return Row(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        // Enhancement: use the author's profile image when available.
        SizedBox(
          width: AppDimensions.avatar.w,
          height: AppDimensions.avatar.h,
          child: ClipOval(
            child: AdaptiveImage(
              assetPath: avatarAsset,
              networkUrl: avatarNetworkUrl,
              fallbackIcon: Icons.person,
            ),
          ),
        ),
        SizedBox(width: AppSpacing.md.w),
        Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              CustomText(
                text: authorName,
                fontSize: 15,
                fontWeight: FontWeight.w700,
              ),
              SizedBox(height: AppSpacing.xs.h),
              CustomText(
                text: date,
                fontSize: 12,
                color: AppColors.secondaryText,
              ),
            ],
          ),
        ),
        IconButton(
          tooltip: 'More options',
          icon: const Icon(Icons.more_horiz),
          color: AppColors.secondaryText,
          iconSize: 22.r,
          onPressed: () {},
        ),
      ],
    );
  }
}

class _EngagementSummary extends StatelessWidget {
  const _EngagementSummary({
    required this.likes,
    required this.comments,
    required this.shares,
  });

  final int likes;
  final int comments;
  final int shares;

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        Icon(Icons.favorite, color: AppColors.secondary, size: 18.r),
        SizedBox(width: AppSpacing.xs.w),
        CustomText(text: '$likes', fontSize: 13),
        const Spacer(),
        Expanded(
          child: CustomText(
            text: '$comments Comments  $shares Shares',
            fontSize: 12,
            color: AppColors.secondaryText,
            textAlign: TextAlign.right,
            maxLines: 1,
            overflow: TextOverflow.ellipsis,
          ),
        ),
      ],
    );
  }
}

// The action row is a separate reusable component so all posts share
// identical action spacing and touch behavior.
class _PostActions extends StatelessWidget {
  const _PostActions({required this.onLike});

  final VoidCallback onLike;

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceEvenly,
      children: [
        Expanded(
          child: _PostActionButton(
            icon: Icons.thumb_up_outlined,
            label: 'Like',
            onTap: onLike,
          ),
        ),
        const Expanded(
          child: _PostActionButton(
            icon: Icons.comment_outlined,
            label: 'Comment',
          ),
        ),
        const Expanded(
          child: _PostActionButton(icon: Icons.share_outlined, label: 'Share'),
        ),
      ],
    );
  }
}

class _PostActionButton extends StatelessWidget {
  const _PostActionButton({
    required this.icon,
    required this.label,
    this.onTap,
  });

  final IconData icon;
  final String label;
  final VoidCallback? onTap;

  @override
  Widget build(BuildContext context) {
    return Semantics(
      button: true,
      label: label,
      child: InkWell(
        onTap: onTap,
        borderRadius: BorderRadius.circular(AppRadius.small.r),
        child: ConstrainedBox(
          constraints: BoxConstraints(
            minHeight: AppDimensions.minTouchTarget.h,
          ),
          child: Padding(
            padding: EdgeInsets.symmetric(horizontal: AppSpacing.sm.w),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Icon(icon, color: AppColors.secondaryText, size: 20.r),
                SizedBox(width: AppSpacing.xs.w),
                Flexible(
                  child: CustomText(
                    text: label,
                    fontSize: 13,
                    fontWeight: FontWeight.w600,
                    color: AppColors.secondaryText,
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}

// Reusable comment input component. It is a real TextField so the user can
// focus it and type, while the post screen remains responsible for any future
// comment-submission state.
class CommentInput extends StatelessWidget {
  const CommentInput({super.key});

  @override
  Widget build(BuildContext context) {
    return TextField(
      minLines: 1,
      maxLines: 3,
      textInputAction: TextInputAction.newline,
      style: AppTypography.body,
      decoration: InputDecoration(
        hintText: 'Write a comment...',
        hintStyle: AppTypography.secondary,
        prefixIcon: const Icon(Icons.chat_bubble_outline),
        prefixIconColor: AppColors.secondaryText,
      ),
    );
  }
}
