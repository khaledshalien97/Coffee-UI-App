import 'package:flutter/material.dart';

class BottomNavBarWidget extends StatefulWidget {
  const BottomNavBarWidget({super.key});

  @override
  State<BottomNavBarWidget> createState() => _BottomNavBarWidgetState();
}

class _BottomNavBarWidgetState extends State<BottomNavBarWidget> {
    int _currentIndex = 0;
  @override
  Widget build(BuildContext context) {
    return BottomNavigationBar(
        backgroundColor: Color(0xffFFFFFF),
        currentIndex: _currentIndex,
        onTap: (index) {
          setState(() => _currentIndex = index);
        },
        elevation: 0,
        selectedItemColor: Color(0xff0E6B42),
        unselectedItemColor: Color(0xffA09A9A).withOpacity(0.63),
        type: BottomNavigationBarType.fixed,
        items: [
          BottomNavigationBarItem(
            icon: Image.asset("assets/images/home.png"),
            label: "Home",
          ),
          BottomNavigationBarItem(
            icon: Image.asset("assets/images/favorite.png"),
            label: "Favorite",
          ),
          BottomNavigationBarItem(
            icon: Image.asset("assets/images/cart.png"),
            label: "Cart",
          ),
          BottomNavigationBarItem(
            icon: Image.asset("assets/images/profile.png"),
            label: "Profile",
          ),
        ],
      );
      
  }
}