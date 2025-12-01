import 'package:flutter/material.dart';
import 'pages/home_page.dart'; 
import 'pages/spending_report_page.dart'; 
import 'pages/profile_page.dart';


void main() {
  runApp(const AssignmentApp());
}

class AssignmentApp extends StatelessWidget {
  const AssignmentApp({super.key});

  @override
  Widget build(BuildContext context) {
    const Color primaryBlue = Color(0xFF4C6FFF); 
    
    return MaterialApp(
      title: 'Assignment 2 Flutter UI',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(seedColor: primaryBlue).copyWith(
          primary: primaryBlue,
          secondary: primaryBlue,
        ),
        scaffoldBackgroundColor: const Color(0xFFF7F7F7),
        useMaterial3: true,
      ),
      home: const MainScreen(),
    );
  }
}

class MainScreen extends StatefulWidget {
  const MainScreen({super.key});

  @override
  State<MainScreen> createState() => _MainScreenState();
}

class _MainScreenState extends State<MainScreen> {
  int _currentIndex = 0; 
  final PageController _pageController = PageController();

  final List<Widget> _pages = [
    const HomePageContent(),         // Page 1
    const SpendingReportPage(),      // Page 2
    const ProfilePage(),             // Page 4
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: PageView(
        controller: _pageController,
        // Disables swiping to force navigation via the BottomNavigationBar
        physics: const NeverScrollableScrollPhysics(), 
        children: _pages,
      ),
      bottomNavigationBar: BottomNavigationBar(
        currentIndex: _currentIndex,
        onTap: (index) {
          setState(() {
            _currentIndex = index;
          });
          // Jumps to the page when a tab is pressed
          _pageController.jumpToPage(index);
        },
        type: BottomNavigationBarType.fixed,
        selectedItemColor: const Color(0xFF4C6FFF),
        unselectedItemColor: Colors.grey.shade500,
        showSelectedLabels: true,
        showUnselectedLabels: false,
        backgroundColor: Colors.white,
        items: const [
          BottomNavigationBarItem(icon: Icon(Icons.home_outlined), label: "Home"),
          BottomNavigationBarItem(icon: Icon(Icons.bar_chart_outlined), label: "Reports"),

          BottomNavigationBarItem(icon: Icon(Icons.person_outline), label: "Profile"),
        ],
      ),
    );
  }
}


  @override
  Widget build(BuildContext context) {
    return const Center(child: Text("Page 3: My Cards (UI Not Required)", style: TextStyle(fontSize: 18, color: Colors.black54)));
  }