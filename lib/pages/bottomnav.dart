
import 'package:flutter/material.dart';
import 'package:magrismart/pages/profile.dart';
import 'package:magrismart/pages/search.dart';
import 'package:curved_navigation_bar/curved_navigation_bar.dart';
import 'home.dart';
import 'order.dart';



class BottomNav extends StatefulWidget{
  const BottomNav ({super.key});

  @override
  State<BottomNav> createState() => _BottomNavState();
}

class _BottomNavState extends State<BottomNav> {
  late List<Widget> pages;

  late Home Hompage;
  late Order order;
  late Search search;
  late Profile profilePage;

  int currentTabIndex = 0;

  @override
  void initState() {
    Hompage = Home();
    order = Order();
    search = Search();
    profilePage = Profile();

    pages = [Hompage, order, search, profilePage];
    super.initState();
  }
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      bottomNavigationBar: CurvedNavigationBar(
        height: 70,
        backgroundColor: Colors.white,
        color: Colors.black,
        animationDuration: Duration(milliseconds: 500),
        onTap: (int index) {
          setState(() {
            currentTabIndex = index;
          });
        },
        items: [
          Icon(
            Icons.home,
            color: Colors.white,
            size: 30.0,
          ),
          Icon(Icons.shopping_bag, color: Colors.white, size: 30.0,),
          Icon(Icons.search, color: Colors.white, size: 30.0,),
          Icon(Icons.person, color: Colors.white, size: 30.0,),
        ],
      ),
      body: pages[currentTabIndex],
    );
  }
}