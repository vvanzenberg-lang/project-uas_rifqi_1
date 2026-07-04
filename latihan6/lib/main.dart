import 'package:flutter/material.dart';
import 'package:firebase_core/firebase_core.dart';
import 'package:latihan6/pages/dashboard.dart';
import 'package:latihan6/pages/profile.dart';
import 'package:latihan6/auth/auth_page.dart';
import 'package:latihan6/firebase_options.dart';
import 'package:salomon_bottom_bar/salomon_bottom_bar.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();

  await Firebase.initializeApp(
    options: DefaultFirebaseOptions.currentPlatform,
  );

  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Authentication',
      theme: ThemeData(
        primarySwatch: Colors.blue,
        useMaterial3: true,
      ),

      // HALAMAN AWAL
      home: const AuthPage(),
    );
  }
}

class MainNavigationPage extends StatefulWidget {
  const MainNavigationPage({super.key});

  @override
  State<MainNavigationPage> createState() =>
      _MainNavigationPageState();
}

class _MainNavigationPageState
    extends State<MainNavigationPage> {
  int currentPage = 0;

  final List<Widget> _pages = [
    DashboardPage(),
    ProfilePage(),
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: _pages[currentPage],

      bottomNavigationBar: SalomonBottomBar(
        currentIndex: currentPage,

        onTap: (i) {
          setState(() {
            currentPage = i;
          });
        },

        items: [
          SalomonBottomBarItem(
            icon: const Icon(Icons.home),
            title: const Text('Beranda'),
            selectedColor: Colors.blue,
          ),

          SalomonBottomBarItem(
            icon: const Icon(Icons.person),
            title: const Text('Profile'),
            selectedColor: Colors.blue,
          ),
        ],
      ),
    );
  }
}