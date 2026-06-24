import 'package:flutter/material.dart';
import 'package:savora_app/pages/about_page.dart';
import 'package:savora_app/pages/cart_page.dart';
import 'package:savora_app/pages/favorite_page.dart';
import 'package:savora_app/pages/search_page.dart';
import 'package:savora_app/widgets/custom_buttom_nav.dart';
import 'package:savora_app/pages/home_page.dart';

class MainScreen extends StatefulWidget {
  const MainScreen({super.key});

  @override
  State<MainScreen> createState() => _MainScreenState();
}

class _MainScreenState extends State<MainScreen> {
  int _selectedIndex = 2;
  

  @override
  Widget build(BuildContext context) {
    final List<Widget> pages = [
      const SearchPage(),
      const FavoritePage(),
      const HomePage(),
      const CartPage(),
      const AboutPage(),
    ];

    return Scaffold(
      body: pages[_selectedIndex],
      bottomNavigationBar: CustomBottomNav(
        currentIndex: _selectedIndex,
        onTap: (index) {
          setState(() {
            _selectedIndex = index;
          });
        },
      ),
    );
  }
}