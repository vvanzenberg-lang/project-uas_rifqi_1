import 'package:flutter/material.dart';
import 'package:salomon_bottom_bar/salomon_bottom_bar.dart';
import 'dart:io';
import 'package:image_picker/image_picker.dart';

File file = File('/storage/emulated/0/Download/test.jpg');

class MyApp {
  final ImagePicker picker = ImagePicker();

  Future<void> pickImage() async {
    final XFile? image =
        await picker.pickImage(source: ImageSource.gallery);

    if (image != null) {
      print(image.path);
    }
  }
}



void main() {
  runApp(const MaterialApp(
    debugShowCheckedModeBanner: false,
    home: Pertemuan3Page(),
  ));
}

class Pertemuan3Page extends StatefulWidget {
  const Pertemuan3Page({Key? key}) : super(key: key);

  @override
  State<Pertemuan3Page> createState() => _Pertemuan3PageState();
}

class _Pertemuan3PageState extends State<Pertemuan3Page> {
  String nama = "Nazwa Fadya Mayanti";
  String kampus = "Universitas Pamulang";

  var _currentIndex = 0;    

  List<Widget> get _pages => [
        _buildHome(),      
        _buildCalendar(),  
        _buildMaps(),      // Sekarang sudah berisi!
        _buildSearch(),    
        _buildProfile(),   
      ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF8F9FA),
      appBar: AppBar(
        title: const Text("Pertemuan 3", style: TextStyle(fontWeight: FontWeight.bold)),
        backgroundColor: const Color.fromARGB(255, 22, 63, 244),
        foregroundColor: Colors.black,
        elevation: 0,
        actions: [
          IconButton(onPressed: () {}, icon: const Icon(Icons.notifications_none)),
        ],
      ),
      body: IndexedStack(
        index: _currentIndex,
        children: _pages,
      ),
      bottomNavigationBar: SafeArea(
  child: Padding(
    padding: const EdgeInsets.symmetric(horizontal: 20),
    child: SalomonBottomBar(
      currentIndex: _currentIndex,
      onTap: (i) => setState(() => _currentIndex = i),
      items: [
        SalomonBottomBarItem(
          icon: const Icon(Icons.home),
          title: const Text("Beranda"),
          selectedColor: Colors.purple,
        ),
        SalomonBottomBarItem(
          icon: const Icon(Icons.calendar_month),
          title: const Text("Kalender"),
          selectedColor: Colors.orange,
        ),
        SalomonBottomBarItem(
          icon: const Icon(Icons.map),
          title: const Text("Maps"),
          selectedColor: Colors.teal,
        ),
        SalomonBottomBarItem(
          icon: const Icon(Icons.search),
          title: const Text("Search"),
          selectedColor: Colors.blue,
        ),
        SalomonBottomBarItem(
          icon: const Icon(Icons.person),
          title: const Text("Profil"),
          selectedColor: Colors.pink,
        ),
      ],
    ),
  ),
),
    );
  }

void _showEditDialog() {
  TextEditingController namaController =
      TextEditingController(text: nama);
  TextEditingController kampusController =
      TextEditingController(text: kampus);

  showDialog(
    context: context,
    builder: (context) {
      return AlertDialog(
        title: const Text("Edit Profil"),
        content: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            TextField(
              controller: namaController,
              decoration: const InputDecoration(labelText: "Nama"),
            ),
            TextField(
              controller: kampusController,
              decoration: const InputDecoration(labelText: "Kampus"),
            ),
          ],
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: const Text("Batal"),
          ),
          ElevatedButton(
            onPressed: () {
              setState(() {
                nama = namaController.text;
                kampus = kampusController.text;
              });
              Navigator.pop(context);
            },
            child: const Text("Simpan"),
          )
        ],
      );
    },
  );
}

  // --- HALAMAN MAPS (YANG SUDAH DIPERBAIKI) ---
  Widget _buildMaps() {
  return Stack(
    children: [
      // 🌈 Background Gradient biar beda
      Container(
        width: double.infinity,
        height: double.infinity,
        decoration: const BoxDecoration(
          gradient: LinearGradient(
            colors: [Color(0xFF4FACFE), Color(0xFF00F2FE)],
            begin: Alignment.topCenter,
            end: Alignment.bottomCenter,
          ),
        ),
      ),

      // 📍 Marker utama
      Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Container(
              padding: const EdgeInsets.all(10),
              decoration: BoxDecoration(
                color: Colors.white,
                shape: BoxShape.circle,
                boxShadow: [
                  BoxShadow(
                    color: Colors.black.withValues(alpha: 0.2),
                    blurRadius: 10,
                  )
                ],
              ),
              child: const Icon(Icons.location_on,
                  size: 50, color: Colors.red),
            ),
            const SizedBox(height: 10),
            const Text(
              "Lokasi Kamu",
              style: TextStyle(
                  fontWeight: FontWeight.bold, color: Colors.white),
            ),
            const Text(
              "-6.2088, 106.8456",
              style: TextStyle(color: Colors.white70, fontSize: 12),
            ),
          ],
        ),
      ),

      // 🔍 Search bar
      Positioned(
        top: 20,
        left: 20,
        right: 20,
        child: Container(
          padding: const EdgeInsets.symmetric(horizontal: 15),
          height: 50,
          decoration: BoxDecoration(
            color: Colors.white,
            borderRadius: BorderRadius.circular(30),
            boxShadow: const [
              BoxShadow(color: Colors.black12, blurRadius: 10)
            ],
          ),
          child: const Row(
            children: [
              Icon(Icons.search, color: Colors.grey),
              SizedBox(width: 10),
              Text("Cari lokasi...", style: TextStyle(color: Colors.grey)),
            ],
          ),
        ),
      ),

      // 📦 Bottom card (lebih modern)
      Positioned(
        bottom: 20,
        left: 0,
        right: 0,
        child: SizedBox(
          height: 110,
          child: ListView(
            scrollDirection: Axis.horizontal,
            padding: const EdgeInsets.symmetric(horizontal: 20),
            children: [
              _buildMapCard("Cafe Hits", "1.2 km", Icons.local_cafe, Colors.brown),
              _buildMapCard("Resto Padang", "0.5 km", Icons.restaurant, Colors.orange),
              _buildMapCard("SPBU", "2.0 km", Icons.local_gas_station, Colors.blue),
            ],
          ),
        ),
      ),
    ],
  );
}

  Widget _buildMapCard(String name, String dist, IconData icon, Color color) {
    return Container(
      width: 160,
      margin: const EdgeInsets.only(right: 15),
      padding: const EdgeInsets.all(12),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(15),
        boxShadow: [BoxShadow(color: Colors.black12, blurRadius: 5)],
      ),
      child: Row(
        children: [
          CircleAvatar(
            backgroundColor: color.withOpacity(0.1),
            child: Icon(icon, color: color, size: 20),
          ),
          const SizedBox(width: 10),
          Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Text(name, style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 12)),
              Text(dist, style: const TextStyle(color: Colors.grey, fontSize: 10)),
            ],
          ),
        ],
      ),
    );
  }

 // --- HALAMAN BERANDA ---
Widget _buildHome() {
  return ListView(
    padding: const EdgeInsets.all(20),
    children: [
      const Text("Selamat Datang! 👋",
          style: TextStyle(fontSize: 24, fontWeight: FontWeight.bold)),
      const SizedBox(height: 10),
      const Text("Cek aktivitasmu hari ini",
          style: TextStyle(color: Colors.grey)),
      const SizedBox(height: 20),

      // Banner
      Container(
        height: 150,
        decoration: BoxDecoration(
          gradient: const LinearGradient(colors: [Colors.purple, Colors.blue]),
          borderRadius: BorderRadius.circular(20),
        ),
        child: const Center(
          child: Text(
            "Special Offer 50%",
            style: TextStyle(
                color: Colors.white,
                fontSize: 20,
                fontWeight: FontWeight.bold),
          ),
        ),
      ),

      const SizedBox(height: 20),

      // Judul
      const Text("Menu Favorit",
          style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold)),
      const SizedBox(height: 10),

      // 🔥 INI YANG DIPERBAIKI (TANPA Scaffold)
      Wrap(
        spacing: 10,
        runSpacing: 10,
        children: [
          _buildSmallCard(Icons.fastfood, "Makan", Colors.orange),
          _buildSmallCard(Icons.movie, "Film", Colors.red),
          _buildSmallCard(Icons.flight, "Trip", Colors.blue),
          _buildSmallCard(Icons.favorite, "Favorit", Colors.pink),
        ],
      ),
    ],
  );
}
  // --- HALAMAN KALENDAR ---
  Widget _buildCalendar() {
  return SingleChildScrollView(
    child: Column(
      children: [
        CalendarDatePicker(
          initialDate: DateTime.now(),
          firstDate: DateTime(2000),
          lastDate: DateTime(2100),
          onDateChanged: (val) {},
        ),

        const Divider(),

        Padding(
          padding: const EdgeInsets.all(15),
          child: Column(
            children: [
              _buildAgendaItem("09:00", "Meeting Project A"),
              _buildAgendaItem("13:00", "Belajar Flutter"),
            ],
          ),
        ),
      ],
    ),
  );
}

  // --- HALAMAN SEARCH ---
  Widget _buildSearch() {
    return Padding(
      padding: const EdgeInsets.all(20),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          TextField(
            decoration: InputDecoration(
              hintText: "Cari sesuatu...",
              prefixIcon: const Icon(Icons.search),
              filled: true,
              fillColor: Colors.white,
              border: OutlineInputBorder(
                borderRadius: BorderRadius.circular(15),
                borderSide: BorderSide.none,
              ),
            ),
          ),
          const SizedBox(height: 20),
          const Text("Pencarian Populer", style: TextStyle(fontWeight: FontWeight.bold)),
          const SizedBox(height: 10),
          Wrap(
            spacing: 10,
            children: [
              ActionChip(label: const Text("Flutter"), onPressed: () {}),
              ActionChip(label: const Text("Dart"), onPressed: () {}),
              ActionChip(label: const Text("Mobile Dev"), onPressed: () {}),
            ],
          )
        ],
      ),
    );
  }

  // --- HALAMAN PROFIL ---
  Widget _buildProfile() {
  return SingleChildScrollView(
    child: Center(
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          const CircleAvatar(
            radius: 60,
            backgroundColor: Colors.pink,
            child: Icon(Icons.person, size: 60, color: Colors.white),
          ),

          const SizedBox(height: 20),

          Text(
            nama,
            style: const TextStyle(
              fontSize: 22,
              fontWeight: FontWeight.bold,
            ),
          ),

          Text(
            kampus,
            style: const TextStyle(color: Colors.grey),
          ),

          const SizedBox(height: 30),

          ElevatedButton(
            onPressed: () {
              _showEditDialog();
            },
            style: ElevatedButton.styleFrom(
              backgroundColor: Colors.pink,
              shape: const StadiumBorder(),
            ),
            child: const Text(
              "Edit Profil",
              style: TextStyle(color: Colors.white),
            ),
          ),
        ],
      ),
    ),
  );
}

  // --- WIDGET PENDUKUNG ---
  Widget _buildSmallCard(IconData icon, String label, Color color) {
    return Container(
      width: 100,
      padding: const EdgeInsets.all(15),
      decoration: BoxDecoration(color: Colors.white, borderRadius: BorderRadius.circular(15), boxShadow: [BoxShadow(color: Colors.black.withOpacity(0.05), blurRadius: 10)]),
      child: Column(
        children: [
          Icon(icon, color: color, size: 30),
          const SizedBox(height: 5),
          Text(label, style: const TextStyle(fontWeight: FontWeight.w600)),
        ],
      ),
    );
  }

  Widget _buildAgendaItem(String time, String title) {
    return Card(
      margin: const EdgeInsets.only(bottom: 10),
      child: ListTile(
        leading: Text(time, style: const TextStyle(fontWeight: FontWeight.bold, color: Colors.blue)),
        title: Text(title),
        trailing: const Icon(Icons.check_circle_outline, color: Colors.green),
      ),
    );
  }
}