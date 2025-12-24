import 'package:dot_navigation_bar/dot_navigation_bar.dart';
import 'package:flutter/material.dart';
import 'package:google_nav_bar/google_nav_bar.dart';
import 'package:teiky/core/utils/theme_utils.dart';
import 'package:teiky/features/home/presentation/pages/home_screen.dart';
import 'package:teiky/features/main_layout/presentation/widgets/orders.dart';
import 'package:teiky/features/main_layout/presentation/widgets/profile.dart';
import 'package:teiky/features/main_layout/presentation/widgets/search.dart';

class MainLayoutScreen extends StatefulWidget {
  const MainLayoutScreen({super.key});

  @override
  State<MainLayoutScreen> createState() => _MainLayoutState();
}

class _MainLayoutState extends State<MainLayoutScreen> {
  int _selectedIndex = 0;

  Widget _buildPage(int index) {
    switch (index) {
      case 0:
        return HomeScreen();
      case 1:
        return Search();
      case 2:
        return Orders();
      default:
        return Profile();
    }
  }

  @override
  Widget build(BuildContext context) {
    final isDark = isDarkTheme(context);

    return Scaffold(
      body: _buildPage(_selectedIndex),
      bottomNavigationBar: SafeArea(
        child: Container(
          decoration: BoxDecoration(
            color: Theme.of(context).cardColor,
            boxShadow: [
              BoxShadow(
                color: Colors.black.withValues(alpha: 0.15),
                spreadRadius: 1,
                blurRadius: 8,
                offset: const Offset(0, -2), // sombra hacia arriba
              ),
            ],
          ),
          padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 0),
          child: GNav(
            // rippleColor: Colors.grey[300]!,
            // hoverColor: Colors.grey[100]!,
            // gap: 0,
            activeColor: isDark ? Colors.white : Theme.of(context).primaryColor,
            iconSize: 24,
            textSize: 14,
            padding: EdgeInsets.symmetric(horizontal: 12, vertical: 8),
            duration: Duration(milliseconds: 400),
            // tabBackgroundColor: Colors.grey[100]!,
            style: GnavStyle.oldSchool,
            color: isDark ? Colors.grey[400] : Colors.grey[600],
            tabs: [
              GButton(icon: Icons.home_outlined, text: 'Inicio'),
              GButton(icon: Icons.search_outlined, text: 'Buscar'),
              GButton(icon: Icons.list_alt_rounded, text: 'Pedidos'),
              GButton(icon: Icons.person_outline_outlined, text: 'Perfil'),
            ],
            selectedIndex: _selectedIndex,
            onTabChange: (index) {
              setState(() {
                _selectedIndex = index;
              });
            },
          ),
        ),
      ),
    );
  }
}
