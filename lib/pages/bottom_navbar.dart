import 'package:flutter/material.dart';
import 'package:tes_syklin_apps/pages/home_page.dart';

class BottomNavbar extends StatefulWidget {
  const BottomNavbar({super.key});

  @override
  State<BottomNavbar> createState() => _BottomNavbarState();
}

class _BottomNavbarState extends State<BottomNavbar> {
  // Variabel untuk menyimpan index tab yang sedang dipilih
  int selectedIndex = 0;

  // Daftar halaman yang akan ditampilkan sesuai tab yang dipilih
  static final List<Widget> screenList = [
    HomePage(), // Tab 0 → Halaman Beranda
    Center(child: Text("Halaman Pesanan (dummy)")), // Tab 1 → Dummy Pesanan
    Center(child: Text("Halaman Profil (dummy)")), // Tab 2 → Dummy Profil
  ];

  // Fungsi untuk mengganti halaman sesuai tab yang diklik
  void onItemTapped(int index) {
    setState(() {
      selectedIndex = index;
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: screenList[selectedIndex],
      bottomNavigationBar: Container(
        decoration: BoxDecoration(
          boxShadow: [
            BoxShadow(
              color: Colors.black.withAlpha(
                (0.15 * 255).toInt(),
              ), // warna hitam transparan
              offset: const Offset(
                0,
                -4,
              ), // arah bayangan (dari atas ke bawah negatif Y)
              blurRadius: 15, // tingkat blur
            ),
          ],
        ),
        child: BottomNavigationBar(
          items: [
            BottomNavigationBarItem(
              icon: Padding(
                padding: const EdgeInsets.only(
                  bottom: 4,
                ), // jarak ikon dengan label
                child: Image.asset(
                  'assets/icons/ic-home-green.png',
                  width: 20,
                  height: 20,
                ),
              ),
              label: "Beranda",
            ),
            BottomNavigationBarItem(
              icon: Padding(
                padding: const EdgeInsets.only(bottom: 4),
                child: Image.asset(
                  'assets/icons/ic-pesanan.png',
                  width: 20,
                  height: 20,
                ),
              ),
              label: "Pesanan",
            ),
            BottomNavigationBarItem(
              icon: Padding(
                padding: const EdgeInsets.only(bottom: 4),
                child: Image.asset(
                  'assets/icons/ic-profil.png',
                  width: 20,
                  height: 20,
                ),
              ),
              label: "Profil",
            ),
          ],
          // Index tab yang aktif
          currentIndex: selectedIndex,

          // Fungsi yang dipanggil ketika user tap item menu
          onTap: onItemTapped,

          // Warna background menu bawah
          backgroundColor: Colors.white,

          // Jenis menu: fixed (semua item selalu tampil)
          type: BottomNavigationBarType.fixed,
        ),
      ),
    );
  }
}
