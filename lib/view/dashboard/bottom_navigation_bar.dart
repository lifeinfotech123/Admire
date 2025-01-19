import 'package:flutter/material.dart';
import 'package:olx_india/view/dashboard/chat_list_screen.dart';
import 'package:olx_india/view/dashboard/home_screen.dart';
import 'package:olx_india/view/dashboard/my_ads.dart';
import 'package:olx_india/view/dashboard/profile.dart';

import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:animated_bottom_navigation_bar/animated_bottom_navigation_bar.dart';

import '../../provider/statemanagement_provider.dart';


class AppBottomNavigationBar extends StatelessWidget {
  AppBottomNavigationBar({super.key});

  final List<Widget> _screens = [
    HomeScreen(),
    MyAdsScreen(),
    ChatListScreen(),
    ProfileScreen(),
  ];

  final List<NavigationDestination> _destinations = [
    NavigationDestination(
      icon: Icon(Icons.home_outlined),
      selectedIcon: Icon(Icons.home, color: Colors.blue),
      label: 'Home',
    ),
    NavigationDestination(
      icon: Icon(Icons.add_circle_outline),
      selectedIcon: Icon(Icons.add_circle, color: Colors.blue),
      label: 'Add',
    ),
    NavigationDestination(
      icon: Icon(Icons.chat_bubble_outline),
      selectedIcon: Icon(Icons.chat_bubble, color: Colors.blue),
      label: 'Chat',
    ),
    NavigationDestination(
      icon: Icon(Icons.person_outline),
      selectedIcon: Icon(Icons.person, color: Colors.blue),
      label: 'Profile',
    ),
  ];

  @override
  Widget build(BuildContext context) {
    final bottomNavProvider = Provider.of<StateManagementProvider>(context);

    return Scaffold(
      body: Stack(
        children: [
          // Animated page transition
          AnimatedSwitcher(
            duration: const Duration(milliseconds: 300),
            transitionBuilder: (Widget child, Animation<double> animation) {
              return FadeTransition(
                opacity: animation,
                child: child,
              );
            },
            child: _screens[bottomNavProvider.currentIndex],
          ),

          // Gradient overlay at the bottom
          Positioned(
            bottom: 0,
            left: 0,
            right: 0,
            height: 80,
            child: Container(
              decoration: BoxDecoration(
                gradient: LinearGradient(
                  begin: Alignment.topCenter,
                  end: Alignment.bottomCenter,
                  colors: [
                    Colors.transparent,
                    Colors.black.withOpacity(0.05),
                  ],
                ),
              ),
            ),
          ),
        ],
      ),

      floatingActionButton: Container(
        height: 65,
        width: 65,
        child: FittedBox(
          child: FloatingActionButton(
            onPressed: () {
              // Action for FAB
            },
            elevation: 8,
            backgroundColor: Colors.blue,
            child: Container(
              padding: EdgeInsets.all(15),
              decoration: BoxDecoration(
                shape: BoxShape.circle,
                gradient: LinearGradient(
                  colors: [Colors.blue, Colors.blue.shade700],
                ),
              ),
              child: Icon(
                Icons.add,
                size: 32,
                color: Colors.white,
              ),
            ),
          ),
        ),
      ),
      floatingActionButtonLocation: FloatingActionButtonLocation.centerDocked,

      bottomNavigationBar: Container(
        decoration: BoxDecoration(
          boxShadow: [
            BoxShadow(
              color: Colors.black.withOpacity(0.1),
              blurRadius: 10,
              offset: Offset(0, -5),
            ),
          ],
        ),
        child: NavigationBar(
          height: 65,
          backgroundColor: Colors.white,
          elevation: 0,
          selectedIndex: bottomNavProvider.currentIndex,
          onDestinationSelected: (index) => bottomNavProvider.updateIndex(index),
          destinations: _destinations,
          animationDuration: Duration(milliseconds: 300),
          labelBehavior: NavigationDestinationLabelBehavior.alwaysShow,
        ),
      ),
    );
  }
}

