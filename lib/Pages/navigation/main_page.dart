import 'package:farm_guide/Pages/navigation/add_page.dart';
import 'package:farm_guide/Pages/navigation/edu_page.dart';
import 'package:farm_guide/Pages/navigation/home_page.dart';
import 'package:farm_guide/Pages/navigation/profile_page.dart';
import 'package:farm_guide/Pages/navigation/shop_page.dart';
import 'package:farm_guide/constants/colors.dart';
import 'package:flutter/material.dart';
import 'package:persistent_bottom_nav_bar/persistent_bottom_nav_bar.dart';

class MainPage extends StatefulWidget {
  const MainPage({super.key});

  @override
  State<MainPage> createState() => _MainPageState();
}

class _MainPageState extends State<MainPage> {
  final PersistentTabController _controller =
      PersistentTabController(initialIndex: 0);

  List<Widget> _buildScreens() {
    return [
      const HomePage(),
      const ShopPage(),
      const AddPage(),
      const EduPage(),
      const ProfilePage(),
    ];
  }

  List<PersistentBottomNavBarItem> _navBarsItems() {
    return [
      PersistentBottomNavBarItem(
        icon: const Icon(Icons.home),
        title: "Home",
        activeColorPrimary: AppColors.green1,
        inactiveColorPrimary: AppColors.green2,
      ),
      PersistentBottomNavBarItem(
        icon: const Icon(Icons.shopping_cart),
        title: "Shop",
        activeColorPrimary: AppColors.green1,
        inactiveColorPrimary: AppColors.green2,
      ),
      PersistentBottomNavBarItem(
        icon: const Icon(Icons.add_circle, size: 30),
        title: "Add",
        activeColorPrimary: AppColors.green1,
        inactiveColorPrimary: AppColors.green2,
      ),
      PersistentBottomNavBarItem(
        icon: const Icon(Icons.school),
        title: "Edu",
        activeColorPrimary: AppColors.green1,
        inactiveColorPrimary: AppColors.green2,
      ),
      PersistentBottomNavBarItem(
        icon: const Icon(Icons.person),
        title: "Profile",
        activeColorPrimary: AppColors.green1,
        inactiveColorPrimary: AppColors.green2,
      ),
    ];
  }

  @override
  Widget build(BuildContext context) {
    return PersistentTabView(
      context,
      controller: _controller,
      screens: _buildScreens(),
      items: _navBarsItems(),
      confineToSafeArea: true,
      backgroundColor: AppColors.green3,
      handleAndroidBackButtonPress: true,
      resizeToAvoidBottomInset: false,
      stateManagement: false,
      decoration: NavBarDecoration(
        borderRadius: BorderRadius.circular(10.0),
        colorBehindNavBar: Colors.white,
      ),
      navBarStyle: NavBarStyle.style9,
      navBarHeight: MediaQuery.of(context).viewInsets.bottom > 0
          ? 0.0
          : kBottomNavigationBarHeight,
    );
  }
}
