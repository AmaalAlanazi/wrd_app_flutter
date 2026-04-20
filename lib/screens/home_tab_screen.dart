import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:wrd_app/core/themes/theme_app.dart';

class HomeTabScreen extends StatelessWidget {
  const HomeTabScreen({super.key, required this.navigationShell});

  final StatefulNavigationShell navigationShell;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Stack(
        children: [
          navigationShell,
          Positioned(
            left: 0,
            right: 0,
            bottom: 0,
            child: Container(
              decoration: BoxDecoration(
                 gradient: Theme.of(context).brightness == Brightness.dark
            ? AppTheme.darkGradient
            : AppTheme.lightGradient,

              ),
              child: BottomNavigationBar(
                currentIndex: navigationShell.currentIndex,
                onTap: (index) => navigationShell.goBranch(index),
                selectedItemColor: Colors.white,
                unselectedItemColor: Colors.grey,
                showSelectedLabels: false,
                showUnselectedLabels: false,
                items: const [
                  BottomNavigationBarItem(
                    icon: Icon(Icons.home),
                    label: 'Home',
                  ),
                  BottomNavigationBarItem(
                    icon: Icon(Icons.menu_book),
                    label: 'Adhkar',
                  ),
                  BottomNavigationBarItem(
                    icon: Icon(Icons.circle),
                    label: 'Rosary',
                  ),
                   BottomNavigationBarItem(
                    icon: Icon(Icons.auto_awesome),
                    label: 'Names of Allah',
                  ),
                   BottomNavigationBarItem(
                    icon: Icon(Icons.explore),
                    label: 'Qibla',
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
}
