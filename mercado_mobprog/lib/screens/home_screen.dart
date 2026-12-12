import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import '../constants.dart';
import '../widgets/custom_text.dart';
import 'notification_screen.dart';
import 'newsfeed_screen.dart';

// The main screen: a Mercado Connect AppBar and a bottom navigation bar.
// The selected destination is kept alive inside an IndexedStack.

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  int _selectedIndex = 0;

  // Each bottom-navigation item maps to one page in this IndexedStack.
  static const List<Widget> _pages = <Widget>[
    NewsFeedScreen(),
    NotificationScreen(),
    _DestinationPlaceholder(icon: Icons.person_outline, label: 'Profile'),
    _DestinationPlaceholder(icon: Icons.menu, label: 'Menu'),
  ];

  // Lab 2A enhancement: the app-bar title changes with the selected page.
  static const List<String> _appBarTitles = [
    'Mercado Connect',
    'Notifications',
    'Profile',
    'Menu',
  ];

  // Changes the page displayed by the bottom navigation bar.
  void _onItemTapped(int index) {
    setState(() {
      _selectedIndex = index;
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        toolbarHeight: AppDimensions.appBarHeight.h,
        titleSpacing: AppSpacing.lg.w,
        title: Text(
          _appBarTitles[_selectedIndex],
          style: AppTypography.screenTitle,
        ),
      ),
      body: IndexedStack(index: _selectedIndex, children: _pages),
      bottomNavigationBar: BottomNavigationBar(
        items: const <BottomNavigationBarItem>[
          BottomNavigationBarItem(icon: Icon(Icons.home), label: 'Home'),
          BottomNavigationBarItem(
            icon: Icon(Icons.notifications),
            label: 'Notifications',
          ),
          BottomNavigationBarItem(icon: Icon(Icons.person), label: 'Profile'),
          BottomNavigationBarItem(icon: Icon(Icons.menu), label: 'Menu'),
        ],
        currentIndex: _selectedIndex,
        type: BottomNavigationBarType.fixed,
        selectedItemColor: AppColors.primary,
        unselectedItemColor: AppColors.secondaryText,
        onTap: _onItemTapped,
      ),
    );
  }
}

// Additional destinations satisfy the Lab 2A navigation enhancement while
// keeping their content isolated from the feed and notification screens.
class _DestinationPlaceholder extends StatelessWidget {
  const _DestinationPlaceholder({required this.icon, required this.label});

  final IconData icon;
  final String label;

  @override
  Widget build(BuildContext context) {
    return Center(
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          Icon(icon, color: AppColors.primary, size: 42.r),
          SizedBox(height: AppSpacing.md.h),
          CustomText(text: label, fontSize: 18, fontWeight: FontWeight.w700),
          SizedBox(height: AppSpacing.xs.h),
          const CustomText(
            text: 'This section is ready for a future feature.',
            fontSize: 13,
            color: AppColors.secondaryText,
          ),
        ],
      ),
    );
  }
}
