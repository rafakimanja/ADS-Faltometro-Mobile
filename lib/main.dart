import 'package:flutter/material.dart';
import 'pages/home_page.dart';
import 'pages/faltas_page.dart';
import 'pages/disciplinas_page.dart';

void main() {
  runApp(const FaltometroApp());
}

class FaltometroApp extends StatelessWidget {
  const FaltometroApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Faltômetro',
      theme: ThemeData(
        primaryColor: Colors.blue,
        useMaterial3: true,
      ),
      home: const MainNavigation(),
    );
  }
}

class MainNavigation extends StatefulWidget {
  const MainNavigation({super.key});

  @override
  State<MainNavigation> createState() => _MainNavigationState();
}

class _MainNavigationState extends State<MainNavigation> {
  int _currentIndex = 0;

  final screens = const [
    HomePage(),
    FaltasPage(),
    DisciplinasPage(),
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: IndexedStack(
        index: _currentIndex,
        children: screens,
      ),
      bottomNavigationBar: BottomNavigationBar(
        currentIndex: _currentIndex,
        onTap: (i) => setState(() => _currentIndex = i),
        selectedItemColor: Colors.blue,
        items: const [
          BottomNavigationBarItem(
            icon: Icon(Icons.home),
            label: "Home",
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.calendar_today),
            label: "Faltas",
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.list),
            label: "Disciplinas",
          ),
        ],
      ),
    );
  }
}
