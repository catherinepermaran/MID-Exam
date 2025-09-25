import 'package:flutter/material.dart';
import 'package:my_app/CCS.dart';
import 'package:my_app/COA.dart';
import 'package:my_app/COE.dart';
import 'package:my_app/homepage.dart';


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
            homepage(),
            CCS(),
            COA(),
            COE(),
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
            BottomNavigationBarItem(icon: Icon(Icons.home), label: 'homepage'),
            BottomNavigationBarItem(icon: Icon(Icons.work), label: 'CCS'),
            BottomNavigationBarItem(icon: Icon(Icons.work), label: 'COA'),
            BottomNavigationBarItem(icon: Icon(Icons.work), label: 'COE'),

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