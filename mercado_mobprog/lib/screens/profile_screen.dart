import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import '../constants.dart';
import '../widgets/adaptive_image.dart';
import '../widgets/custom_button.dart';
import '../widgets/custom_info.dart';
import '../widgets/custom_text.dart';
import '../widgets/post_card.dart';
import 'newsfeed_screen.dart';

// Profile screen for Lab Activity 3A.
// The header, tabs, post cards, About items, and photo grid are composed from
// reusable widgets rather than duplicating presentation code.

class ProfileScreen extends StatefulWidget {
  const ProfileScreen({super.key});

  @override
  State<ProfileScreen> createState() => _ProfileScreenState();
}

class _ProfileScreenState extends State<ProfileScreen> {
  bool _isFollowing = false;

  final List<Post> _profilePosts = [
    Post(
      authorName: 'Princess Nicole Mercado',
      date: 'November 23, 2026',
      text:
          'I am learning how to structure a Flutter application using reusable widgets!',
      likes: 100,
      comments: 42,
      shares: 5,
      avatarAsset: 'assets/images/princess.png',
    ),
    Post(
      authorName: 'Princess Nicole Mercado',
      date: 'November 28, 2026',
      text:
          'Exploring asset images, network images, and reusable profile widgets.',
      likes: 126,
      comments: 35,
      shares: 6,
      avatarAsset: 'assets/images/princess.png',
      imageUrl: 'https://picsum.photos/id/1018/800/400',
    ),
    Post(
      authorName: 'Princess Nicole Mercado',
      date: 'December 2, 2026',
      text: 'Testing the new About and Photos tabs for Lab Activity 3A.',
      likes: 148,
      comments: 41,
      shares: 7,
      avatarAsset: 'assets/images/princess.png',
      imageAsset: 'assets/images/post_image.png',
    ),
  ];

  final List<_PhotoSource> _photos = const [
    _PhotoSource(assetPath: 'assets/images/princess.png'),
    _PhotoSource(assetPath: 'assets/images/sofiya.png'),
    _PhotoSource(assetPath: 'assets/images/post_image.png'),
    _PhotoSource(networkUrl: 'https://picsum.photos/id/237/400/400'),
    _PhotoSource(networkUrl: 'https://picsum.photos/id/1025/400/400'),
    _PhotoSource(networkUrl: 'https://picsum.photos/id/1074/400/400'),
  ];

  @override
  Widget build(BuildContext context) {
    return DefaultTabController(
      length: 3,
      child: NestedScrollView(
        headerSliverBuilder: (context, innerBoxIsScrolled) => [
          SliverToBoxAdapter(child: _profileHeader()),
          SliverPersistentHeader(
            pinned: true,
            delegate: _TabBarDelegate(
              const TabBar(
                tabs: [
                  Tab(text: 'Posts'),
                  Tab(text: 'About'),
                  Tab(text: 'Photos'),
                ],
              ),
            ),
          ),
        ],
        body: TabBarView(children: [_postsTab(), _aboutTab(), _photosTab()]),
      ),
    );
  }

  Widget _profileHeader() {
    return Container(
      color: AppColors.surface,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          SizedBox(
            width: double.infinity,
            height: 190.h,
            child: AdaptiveImage(
              networkUrl: 'https://picsum.photos/id/1018/800/400',
              fallbackIcon: Icons.landscape_outlined,
            ),
          ),
          Transform.translate(
            offset: Offset(AppSpacing.lg.w, -AppDimensions.avatar.h / 2),
            child: _profileAvatar(),
          ),
          Padding(
            padding: EdgeInsets.fromLTRB(
              AppSpacing.lg.w,
              0,
              AppSpacing.lg.w,
              AppSpacing.lg.h,
            ),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                CustomText(
                  text: 'Princess Nicole Mercado',
                  fontSize: 22,
                  fontWeight: FontWeight.w700,
                ),
                SizedBox(height: AppSpacing.sm.h),
                const _ProfileStats(),
                SizedBox(height: AppSpacing.lg.h),
                Row(
                  children: [
                    CustomButton(
                      buttonName: _isFollowing ? 'Following' : 'Follow',
                      onPressed: () =>
                          setState(() => _isFollowing = !_isFollowing),
                    ),
                    SizedBox(width: AppSpacing.sm.w),
                    const CustomButton(
                      buttonName: 'Message',
                      buttonType: 'outlined',
                      fontColor: AppColors.primary,
                      onPressed: null,
                    ),
                  ],
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _profileAvatar() {
    return Container(
      width: AppDimensions.avatar.w,
      height: AppDimensions.avatar.h,
      decoration: BoxDecoration(
        shape: BoxShape.circle,
        border: Border.all(color: AppColors.surface, width: 4.w),
      ),
      child: ClipOval(
        child: AdaptiveImage(
          assetPath: 'assets/images/princess.png',
          fallbackIcon: Icons.person,
        ),
      ),
    );
  }

  Widget _postsTab() {
    return ListView.builder(
      padding: EdgeInsets.symmetric(vertical: AppSpacing.sm.h),
      itemCount: _profilePosts.length,
      itemBuilder: (context, index) {
        final post = _profilePosts[index];
        return PostCard(
          authorName: post.authorName,
          date: post.date,
          text: post.text,
          likes: post.likes,
          comments: post.comments,
          shares: post.shares,
          avatarAsset: post.avatarAsset,
          avatarNetworkUrl: post.avatarNetworkUrl,
          imageAsset: post.imageAsset,
          imageUrl: post.imageUrl,
          onLike: () {},
        );
      },
    );
  }

  Widget _aboutTab() {
    return ListView(
      padding: EdgeInsets.all(AppSpacing.lg.w),
      children: const [
        CustomInformation(
          name: 'Studies',
          post: 'Mercado Connect',
          description: 'Learning Flutter mobile application development.',
          icon: Icon(Icons.school_outlined),
        ),
        SizedBox(height: AppSpacing.sm),
        CustomInformation(
          name: 'Works',
          post: 'Mobile Development Projects',
          description: 'Building reusable and responsive app interfaces.',
          icon: Icon(Icons.work_outline),
        ),
        SizedBox(height: AppSpacing.sm),
        CustomInformation(
          name: 'Lives in',
          post: 'Manila',
          description: 'Philippines',
          icon: Icon(Icons.location_on_outlined),
        ),
      ],
    );
  }

  Widget _photosTab() {
    return GridView.builder(
      padding: EdgeInsets.all(AppSpacing.lg.w),
      itemCount: _photos.length,
      gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
        crossAxisCount: 3,
        crossAxisSpacing: AppSpacing.sm.w,
        mainAxisSpacing: AppSpacing.sm.h,
        childAspectRatio: 1,
      ),
      itemBuilder: (context, index) {
        final photo = _photos[index];
        return AdaptiveImage(
          assetPath: photo.assetPath,
          networkUrl: photo.networkUrl,
          borderRadius: BorderRadius.circular(AppRadius.small.r),
          fallbackIcon: Icons.photo_outlined,
        );
      },
    );
  }
}

class _ProfileStats extends StatelessWidget {
  const _ProfileStats();

  @override
  Widget build(BuildContext context) {
    return Wrap(
      spacing: AppSpacing.lg.w,
      runSpacing: AppSpacing.sm.h,
      children: [
        const _ProfileStat(value: '128', label: 'followers'),
        const _ProfileStat(value: '86', label: 'following'),
      ],
    );
  }
}

class _ProfileStat extends StatelessWidget {
  const _ProfileStat({required this.value, required this.label});

  final String value;
  final String label;

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        CustomText(text: value, fontSize: 15, fontWeight: FontWeight.w700),
        SizedBox(width: AppSpacing.xs.w),
        CustomText(text: label, fontSize: 13, color: AppColors.secondaryText),
      ],
    );
  }
}

class _PhotoSource {
  const _PhotoSource({this.assetPath, this.networkUrl});

  final String? assetPath;
  final String? networkUrl;
}

class _TabBarDelegate extends SliverPersistentHeaderDelegate {
  const _TabBarDelegate(this.tabBar);

  final TabBar tabBar;

  @override
  double get minExtent => 48;

  @override
  double get maxExtent => 48;

  @override
  Widget build(
    BuildContext context,
    double shrinkOffset,
    bool overlapsContent,
  ) {
    return Container(color: AppColors.surface, child: tabBar);
  }

  @override
  bool shouldRebuild(covariant _TabBarDelegate oldDelegate) => false;
}
