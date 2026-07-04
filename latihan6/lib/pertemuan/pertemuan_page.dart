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

class PertemuanPage extends StatelessWidget {
  PertemuanPage({super.key});

  final List<Map<String, dynamic>> data = [
    {
      "title": "Pertemuan 1",
      "icon": Icons.auto_stories,
      "color": Colors.red,
      "page": HelloWorldPage(),
    },
    {
      "title": "Pertemuan 2",
      "icon": Icons.auto_stories,
      "color": Colors.teal,
      "page": const Pertemuan2Page(),
    },
    {
      "title": "Pertemuan 3",
      "icon": Icons.auto_stories,
      "color": Colors.pink,
      "page": const Pertemuan3Page(),
    },
    {
      "title": "Pertemuan 4",
      "icon": Icons.auto_stories,
      "color": Colors.amber,
      "page": const MainPage(),
    },
    {
      "title": "Pertemuan 5",
      "icon": Icons.auto_stories,
      "color": Colors.blue,
      "page": ListviewPage(),
    },
    {
      "title": "Pertemuan 6",
      "icon": Icons.auto_stories,
      "color": Colors.green,
      "page": CheckboxPage(),
    },
    {
      "title": "Pertemuan 7",
      "icon": Icons.auto_stories,
      "color": Colors.orange,
      "page": RadioButtonPage(),
    },
    {
      "title": "Pertemuan 8",
      "icon": Icons.auto_stories,
      "color": Colors.purple,
      "page": AutocompletespinPage(),
    },
    {
      "title": "Pertemuan 9",
      "icon": Icons.auto_stories,
      "color": Colors.indigo,
      "page": Pertemuan9Page(),
    },
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.grey[100],

      appBar: AppBar(
        title: const Text(
          "Daftar Pertemuan",
          style: TextStyle(fontWeight: FontWeight.bold),
        ),
        centerTitle: true,
        backgroundColor: Colors.blueAccent,
      ),

      body: ListView.builder(
        padding: const EdgeInsets.all(12),
        itemCount: data.length,
        itemBuilder: (context, index) {
          final item = data[index];

          return Card(
            elevation: 4,
            margin: const EdgeInsets.symmetric(vertical: 8),
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(15),
            ),
            child: ListTile(
              leading: CircleAvatar(
                backgroundColor: item["color"].withOpacity(0.2),
                child: Icon(
                  item["icon"],
                  color: item["color"],
                ),
              ),
              title: Text(
                item["title"],
                style: const TextStyle(
                  fontWeight: FontWeight.w600,
                ),
              ),
              trailing: const Icon(Icons.arrow_forward_ios),
              onTap: () {
                Navigator.push(
                  context,
                  MaterialPageRoute(
                    builder: (_) => item["page"],
                  ),
                );
              },
            ),
          );
        },
      ),
    );
  }
}