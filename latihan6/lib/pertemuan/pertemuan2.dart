import 'package:flutter/material.dart';

class Pertemuan2Page extends StatelessWidget {
  const Pertemuan2Page({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFFFF5F7), // Background Pink Sangat Muda
      body: SingleChildScrollView(
        child: Column(
          children: [
            // --- HEADER DENGAN GRADIENT PINK ---
            Stack(
              alignment: Alignment.center,
              clipBehavior: Clip.none,
              children: [
                Container(
                  height: 220,
                  width: double.infinity,
                  decoration: const BoxDecoration(
                    gradient: LinearGradient(
                      begin: Alignment.topLeft,
                      end: Alignment.bottomRight,
                      colors: [
                        Color(0xFFFF80AB), // Pink Cerah
                        Color(0xFFF48FB1), // Pink Lembut
                      ],
                    ),
                    borderRadius: BorderRadius.only(
                      bottomLeft: Radius.circular(50),
                      bottomRight: Radius.circular(50),
                    ),
                  ),
                ),
                // Tombol Back Custom
                Positioned(
                  top: 50,
                  left: 20,
                  child: CircleAvatar(
                    backgroundColor: Colors.white.withOpacity(0.3),
                    child: IconButton(
                      icon: const Icon(Icons.arrow_back, color: Colors.white),
                      onPressed: () => Navigator.pop(context),
                    ),
                  ),
                ),
                // Foto Profil melayang
                Positioned(
                  bottom: -50,
                  child: Container(
                    padding: const EdgeInsets.all(5),
                    decoration: const BoxDecoration(
                      color: Colors.white,
                      shape: BoxShape.circle,
                      boxShadow: [
                        BoxShadow(
                          color: Colors.black12,
                          blurRadius: 10,
                          offset: Offset(0, 5),
                        )
                      ],
                    ),
                    child: const CircleAvatar(
                      radius: 60,
                      backgroundColor: Color(0xFFFCE4EC),
                      // Menggunakan foto lokal yang sudah diperbaiki namanya
                      backgroundImage: AssetImage('assets/my_foto.jpeg'),
                    ),
                  ),
                ),
              ],
            ),

            const SizedBox(height: 60),

            // --- NAMA & STATUS ---
            const Text(
              "Nazwa Fadya Mayanti",
              style: TextStyle(
                fontSize: 26,
                fontWeight: FontWeight.bold,
                color: Color(0xFF880E4F),
              ),
            ),
            const SizedBox(height: 5),
            Container(
              padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 4),
              decoration: BoxDecoration(
                color: const Color(0xFFF8BBD0),
                borderRadius: BorderRadius.circular(20),
              ),
              child: const Text(
                "Mobile App Developer",
                style: TextStyle(
                  color: Colors.white, 
                  fontSize: 12, 
                  fontWeight: FontWeight.w600
                ),
              ),
            ),

            const SizedBox(height: 30),

            // --- INFO TILES ---
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 25),
              child: Column(
                children: [
                  _buildPinkTile(Icons.perm_identity, "NIM", "241011700189"),
                  _buildPinkTile(Icons.whatshot_outlined, "Kelas", "04SIFE004"),
                  _buildPinkTile(Icons.location_on_outlined, "Kampus", "Universitas Pamulang"),

                  _buildPinkTile(Icons.school_outlined, "Jurusan", "Sistem Informasi"),
                  _buildPinkTile(Icons.menu_book_outlined, "Prodi", "Ilmu Komputer"),

                  _buildPinkTile(Icons.email_outlined, "Email", "nzwfdy@gmail.com"),
                ],
              ),
            ),

            const SizedBox(height: 20),

            // --- TOMBOL AKSES INTERAKTIF ---
            Padding(
              padding: const EdgeInsets.all(25),
              child: Material( // Material diperlukan agar efek splash InkWell terlihat
                color: Colors.transparent,
                child: InkWell(
                  onTap: () {
                    // Aksi saat diklik: Menampilkan SnackBar
                    ScaffoldMessenger.of(context).showSnackBar(
                      SnackBar(
                        content: const Text("Membuka Portfolio Nazwa Fadya..."),
                        backgroundColor: const Color(0xFFAD1457),
                        behavior: SnackBarBehavior.floating,
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(10)
                        ),
                      ),
                    );
                  },
                  borderRadius: BorderRadius.circular(20),
                  child: Container(
                    height: 60,
                    decoration: BoxDecoration(
                      borderRadius: BorderRadius.circular(20),
                      gradient: const LinearGradient(
                        colors: [Color(0xFFF48FB1), Color(0xFFAD1457)],
                      ),
                      boxShadow: [
                        BoxShadow(
                          color: const Color(0xFFF48FB1).withOpacity(0.4),
                          blurRadius: 15,
                          offset: const Offset(0, 8),
                        )
                      ],
                    ),
                    child: const Center(
                      child: Text(
                        "VIEW PORTFOLIO",
                        style: TextStyle(
                          color: Colors.white,
                          fontWeight: FontWeight.bold,
                          letterSpacing: 1.5,
                        ),
                      ),
                    ),
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  // Widget Helper untuk Baris Informasi
  Widget _buildPinkTile(IconData icon, String title, String value) {
    return Container(
      margin: const EdgeInsets.only(bottom: 15),
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(20),
        border: Border.all(color: const Color(0xFFFCE4EC), width: 1.5),
      ),
      child: Row(
        children: [
          Icon(icon, color: const Color(0xFFF06292), size: 28),
          const SizedBox(width: 20),
          Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(title, style: const TextStyle(color: Colors.grey, fontSize: 12)),
              const SizedBox(height: 2),
              Text(
                value,
                style: const TextStyle(
                  fontWeight: FontWeight.bold,
                  fontSize: 15,
                  color: Color(0xFF424242),
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }
}