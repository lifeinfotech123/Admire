import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:olx_india/view/dashboard/chat_list_screen.dart';
import 'package:olx_india/view/dashboard/home_screen.dart';
import 'package:olx_india/view/dashboard/my_ads.dart';
import 'package:olx_india/view/dashboard/profile.dart';

import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:animated_bottom_navigation_bar/animated_bottom_navigation_bar.dart';

import '../../provider/statemanagement_provider.dart';
import '../category/category_data.dart';


class AppBottomNavigationBar extends StatelessWidget {
  AppBottomNavigationBar({super.key});

  final List<Widget> _screens = [
    HomeScreen(),
    MyAdsScreen(),
    ChatListScreen(),
    ProfileScreen(),
  ];

  @override
  Widget build(BuildContext context) {
    final bottomNavProvider = Provider.of<StateManagementProvider>(context);
    final theme = Theme.of(context);

    final List<NavigationDestination> _destinations = [
      NavigationDestination(
        icon: Icon(Icons.home_outlined,
            color: bottomNavProvider.currentIndex == 0
                ? Colors.cyan
                : Colors.grey),
        selectedIcon: Icon(Icons.home, color: Colors.cyan),
        label: 'Home',
      ),
      NavigationDestination(
        icon: Icon(Icons.add_business_sharp,
            color: bottomNavProvider.currentIndex == 1
                ? Colors.cyan
                : Colors.grey),
        selectedIcon: Icon(Icons.add_business_sharp, color: Colors.cyan),
        label: 'Adds',
      ),
      NavigationDestination(
        icon: Icon(Icons.chat_bubble_outline,
            color: bottomNavProvider.currentIndex == 2
                ? Colors.cyan
                : Colors.grey),
        selectedIcon: Icon(Icons.chat_bubble, color: Colors.cyan),
        label: 'Chat',
      ),
      NavigationDestination(
        icon: Icon(Icons.person_outline,
            color: bottomNavProvider.currentIndex == 3
                ? Colors.cyan
                : Colors.grey),
        selectedIcon: Icon(Icons.person, color: Colors.cyan),
        label: 'Profile',
      ),
    ];

    return Scaffold(
      body: AnimatedSwitcher(
        duration: const Duration(milliseconds: 300),
        transitionBuilder: (Widget child, Animation<double> animation) {
          return FadeTransition(
            opacity: animation,
            child: child,
          );
        },
        child: _screens[bottomNavProvider.currentIndex],
      ),

      floatingActionButton: FloatingActionButton(
        onPressed: () {
          Get.to(CategoryData());
        },
        elevation: 8,
        backgroundColor: bottomNavProvider.currentIndex == 1
            ? Colors.cyan // Selected
            : Colors.cyan, // Not selected
        child: Icon(Icons.add, size: 32, color: Colors.white),
      ),
      floatingActionButtonLocation: FloatingActionButtonLocation.centerDocked,

      bottomNavigationBar: NavigationBar(
        height: 65,
        backgroundColor: theme.colorScheme.surface,
        elevation: 0,
        selectedIndex: bottomNavProvider.currentIndex,
        onDestinationSelected: (index) => bottomNavProvider.updateIndex(index),
        destinations: _destinations,
        animationDuration: Duration(milliseconds: 300),
        labelBehavior: NavigationDestinationLabelBehavior.alwaysShow,
      ),
    );
  }
}
