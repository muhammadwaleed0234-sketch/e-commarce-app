import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:man_app_projectd/pavorits_screens/favorits_screens.dart';
import 'package:man_app_projectd/profile_screens/profile_screen.dart';
import 'package:man_app_projectd/shop_screens/categories_screen.dart';

import 'bag_screens/my_bag_screen.dart';
import 'home_screens/man_page.dart';

class BotomBarScreen extends StatefulWidget {
  const BotomBarScreen({super.key});

  @override
  State<BotomBarScreen> createState() => _BotomBarScreenState();
}

class _BotomBarScreenState extends State<BotomBarScreen> {
  int index = 0;


  List items = [
    ManPage(),
    CategoriesScreen(),
    MyBagScreen(),
    FavoritsScreens(),
    ProfileScreen(),
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      bottomNavigationBar: BottomNavigationBar(
        backgroundColor: Colors.white,
        fixedColor: Color(0xffDB3022),
        iconSize: 30,
        onTap: (value) {
          index = value;
          setState(() {});
        },
       currentIndex: index,
        type: BottomNavigationBarType.fixed,
        items: [
          BottomNavigationBarItem(icon: Icon(Icons.home), label: "Home"),
          BottomNavigationBarItem(
            icon: Icon(Icons.shopping_cart),
            label: "Shop",
          ),
          BottomNavigationBarItem(
            icon: Icon(CupertinoIcons.bag_fill),
            label: "Bag",
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.favorite),
            label: "Favorites",
          ),
          BottomNavigationBarItem(
            icon: Icon(CupertinoIcons.profile_circled),
            label: "Profile",
          ),
        ],
      ),
      body: items[index],
    );
  }
}
