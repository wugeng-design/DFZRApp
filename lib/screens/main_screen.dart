import 'package:flutter/material.dart';
import 'package:dao_app/screens/home_screen.dart';
import 'package:dao_app/screens/thought_screen.dart';
import 'package:dao_app/screens/figure_screen.dart';
import 'package:dao_app/screens/sect_screen.dart';
import 'package:dao_app/screens/search_screen.dart';

class MainScreen extends StatefulWidget {
  const MainScreen({super.key});

  @override
  State<MainScreen> createState() => _MainScreenState();
}

class _MainScreenState extends State<MainScreen> {
  int _selectedIndex = 0;

  static const List<Widget> _widgetOptions = [
    HomeScreen(),
    ThoughtScreen(),
    FigureScreen(),
    SectScreen(),
    SearchScreen(),
  ];

  void _onItemTapped(int index) {
    setState(() {
      _selectedIndex = index;
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: _widgetOptions[_selectedIndex],
      bottomNavigationBar: BottomNavigationBar(
        items: const <BottomNavigationBarItem>[
          BottomNavigationBarItem(
            icon: Icon(Icons.home),
            label: '首页',
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.lightbulb),
            label: '思想',
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.person),
            label: '人物',
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.group),
            label: '派系',
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.search),
            label: '搜索',
          ),
        ],
        currentIndex: _selectedIndex,
        selectedItemColor: Color(0xFFC6A86E),
        unselectedItemColor: Color(0xFF666666),
        onTap: _onItemTapped,
      ),
    );
  }
}