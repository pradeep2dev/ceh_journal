import 'package:cehjournal/view/issue_screen.dart';
import 'package:flutter/material.dart';

import '../view/home_screen.dart';
import '../view/library_screen.dart';
import '../view/news_screen.dart';
import '../view/topics_screen.dart';

class BottomnavbarScreen extends StatefulWidget {
  const BottomnavbarScreen({super.key});

  @override
  State<BottomnavbarScreen> createState() => _BottomnavbarScreenState();
}

class _BottomnavbarScreenState extends State<BottomnavbarScreen> {

  int selectedIndex = 0;

  final List<Widget> screen = [
    HomeScreen(),
    IssueScreen(),
    LibraryScreen(),
    TopicsScreen(),
    NewsScreen(),

  ];
  void onTabTapped(int index) {
    setState(() {
      selectedIndex = index;
    });
  }
  @override
  Widget build(BuildContext context) {
    return Scaffold(

      body: screen[selectedIndex],
      bottomNavigationBar: BottomNavigationBar(
        selectedItemColor: Colors.white,
        unselectedItemColor: Colors.black,
        showSelectedLabels: true,
        showUnselectedLabels: true,
        type: BottomNavigationBarType.fixed,
        backgroundColor: Color(0xff1e77c9),

        onTap: onTabTapped,
        currentIndex: selectedIndex,
        items: [
          BottomNavigationBarItem(
              icon: Icon(Icons.home_filled),
              label: 'Home'
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.menu_book_sharp),
            label: 'Issues',
          ),
          BottomNavigationBarItem(
            icon:  Icon(Icons.bookmarks),
            label: 'Library',
          ),
          BottomNavigationBarItem(
            icon:     Icon(Icons.topic),
            label: 'Topics',
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.notifications_sharp),
            label: 'News ',
          ),
        ],

      ),
    );
  }
}











