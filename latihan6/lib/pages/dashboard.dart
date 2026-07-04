import 'package:flutter/material.dart';
import 'package:latihan6/pertemuan/pertemuan1.dart'; 
import 'package:latihan6/pertemuan/pertemuan2.dart';
import 'package:latihan6/pertemuan/pertemuan3.dart';
import 'package:latihan6/pertemuan/pertemuan4.dart';
import 'package:latihan6/pertemuan/pertemuan5.dart';
import 'package:latihan6/pertemuan/pertemuan6.dart';
import 'package:latihan6/pertemuan/pertemuan7.dart';
import 'package:latihan6/pertemuan/pertemuan8.dart';
import 'package:latihan6/pertemuan/pertemuan9.dart';
import 'package:latihan6/pertemuan/pertemuan_page.dart';
import 'package:latihan6/produk/list_product.dart';
import 'package:latihan6/maps/map_page.dart';
import 'package:latihan6/auth/login_page.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:latihan6/auth/auth_page.dart';

class DashboardPage extends StatelessWidget {
final List<Map<String, dynamic>> menuItems = [
  {
    "title": "Daftar Pertemuan",
    "icon": Icons.menu_book,
    "color": Colors.blue,
    "page": PertemuanPage(),
  },

  {
    "title": "CRUD Produk",
    "icon": Icons.shopping_cart,
    "color": Colors.deepPurple,
    "page": ProductListScreen(),
  },

  {
    "title": "Google Maps",
    "icon": Icons.map,
    "color": Colors.green,
    "page": const MapDirectionScreen(),
  },

  {
    "title": "Logout",
    "icon": Icons.logout,
    "color": Colors.red,
    "page": const LoginPage(),
  },
];

  @override
  Widget build(BuildContext context) {
     final width = MediaQuery.of(context).size.width;
    return Scaffold(
      backgroundColor: Colors.grey[100],
      appBar: AppBar(
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.vertical(bottom: Radius.circular(24)),
        ),
        elevation: 0,
        backgroundColor: Colors.blueAccent,
        title: Text('Dashboard', style: TextStyle(fontWeight: FontWeight.bold)),
        centerTitle: true,
      ),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: GridView.builder(
          itemCount: menuItems.length,
          gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
            crossAxisCount: 2,
            mainAxisSpacing: 16,
            crossAxisSpacing: 16,
            childAspectRatio: 0.85,
          ),
        itemBuilder: (context, index) {
  final item = menuItems[index];

  return _buildMenuCard(
    context,
    title: item['title'],
    icon: item['icon'],
    color: item['color'],
    onTap: () async {
      if (item['title'] == 'Logout') {
        await FirebaseAuth.instance.signOut();

        Navigator.pushAndRemoveUntil(
          context,
          MaterialPageRoute(
            builder: (_) => const AuthPage(),
          ),
          (route) => false,
        );
      } else {
        Navigator.push(
          context,
          MaterialPageRoute(
            builder: (_) => item['page'],
          ),
        );
      }
    },
  );
},
        ),
      ),
    );
  }

  Widget _buildMenuCard(
    BuildContext context, {
    required String title,
    required IconData icon,
    required Color color,
    required VoidCallback onTap,
  }) {
    return Material(
      color: Colors.white,
      borderRadius: BorderRadius.circular(20),
      elevation: 5,
      shadowColor: Colors.black26,
      child: InkWell(
        borderRadius: BorderRadius.circular(20),
        onTap: onTap,
        child: Padding(
          padding: const EdgeInsets.all(12),
          child: Column(
  mainAxisSize: MainAxisSize.min,
  mainAxisAlignment: MainAxisAlignment.center,
            children: [
              // Icon dengan background
              Container(
                padding: EdgeInsets.all(15),
                decoration: BoxDecoration(
                  color: color.withOpacity(0.1),
                  shape: BoxShape.circle,
                ),
                child: Icon(icon, size: 40, color: color),
              ),
              SizedBox(height: 15),
              Text(
                title,
                textAlign: TextAlign.center,
                style: TextStyle(fontSize: 16, fontWeight: FontWeight.w600),
              ),
            ],
          ),
        ),
      ),
    );
  }
}