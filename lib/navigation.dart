import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:my_app/About.dart';
import 'package:my_app/Homepage%20of%20Coffee.dart';
import 'package:my_app/Homepage.dart';

class MainNavigationPage extends StatefulWidget {
  @override
  _MainNavigationPageState createState() => _MainNavigationPageState();
}

class _MainNavigationPageState extends State {
  int _selectedIndex = 2;
  PageController _pageController = PageController(initialPage: 2);

  @override
    Widget build(BuildContext context) {
      return Scaffold(
        body: PageView(
            controller: _pageController,
            children: [
              Homepage(),
              About(),
            ],
            onPageChanged: (index) {
              setState(() {
                _selectedIndex = index;
              });
            },
        ),
        bottomNavigationBar: BottomNavigationBar(
          type: BottomNavigationBarType.fixed,
          currentIndex: _selectedIndex,
          onTap: _onTabTapped,
          selectedItemColor: Colors.red,
          unselectedItemColor: Colors.grey,
          elevation: 8.0,
          backgroundColor: Colors.white,
          items: [
            BottomNavigationBarItem(icon: Icon(Icons.home), label: 'Homepage'),
            BottomNavigationBarItem(icon: Icon(Icons.work), label: 'About'),
          ],

        ),
      );
  }

  void _onTabTapped(int index){
    setState(() {
      _selectedIndex = index;
    });
    _pageController.animateToPage(
        index,
        duration: Duration(milliseconds: 300),
        curve: Curves.easeInOut
    );
  }
  @override
  void dispose() {
    _pageController.dispose();
    super.dispose();
  }
}