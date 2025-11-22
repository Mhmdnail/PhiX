import 'package:flutter/material.dart';
import 'pages/home_page.dart';
import 'pages/trade_page.dart';
import 'pages/growth_page.dart';
import 'pages/card_page.dart';

void main() {
  runApp(const PhiX());
}

class PhiX extends StatefulWidget {
  const PhiX({super.key});

  @override
  State<PhiX> createState() => _PhiXState();
}

class _PhiXState extends State<PhiX> {
  int _currentIndex = 0;

  final pages = const [
    HomePage(),
    TradePage(),
    GrowthPage(),
    CardPage(),
  ];

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: "PhiX",
      theme: ThemeData(
        scaffoldBackgroundColor: const Color(0xFF0D111C),
        primaryColor: const Color(0xFF0D111C),
        appBarTheme: const AppBarTheme(
          backgroundColor: Color(0xFF0D111C),
          elevation: 0,
        ),
        textTheme: const TextTheme(
          bodyMedium: TextStyle(color: Colors.white),
        ),
      ),
      home: Scaffold(
        body: pages[_currentIndex],

        // ⭐ Premium Bottom Nav
        bottomNavigationBar: BottomNavigationBar(
          type: BottomNavigationBarType.fixed,
          backgroundColor: const Color(0xFF111827),
          selectedItemColor: Colors.cyanAccent,
          unselectedItemColor: Colors.white54,
          currentIndex: _currentIndex,
          onTap: (i) => setState(() => _currentIndex = i),
          items: const [
            BottomNavigationBarItem(
              icon: Icon(Icons.home_rounded),
              label: "Home",
            ),
            BottomNavigationBarItem(
              icon: Icon(Icons.swap_vert_rounded),
              label: "Trade",
            ),
            BottomNavigationBarItem(
              icon: Icon(Icons.show_chart_rounded),
              label: "Growth",
            ),
            BottomNavigationBarItem(
              icon: Icon(Icons.credit_card_rounded),
              label: "Card",
            ),
          ],
        ),
      ),
    );
  }
}
