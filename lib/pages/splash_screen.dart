import 'dart:async';

import 'package:flutter/material.dart';
import 'package:tes_syklin_apps/pages/login_page.dart';

class SplashScreen extends StatefulWidget {
  const SplashScreen({super.key});

  @override
  State<SplashScreen> createState() => _SplashScreenState();
}

class _SplashScreenState extends State<SplashScreen> {
  @override
  void initState() {
    super.initState();
    movingPage();
  }

  // Fungsi untuk pindah halaman setelah delay 2 detik
  void movingPage() {
    Timer(Duration(seconds: 2), () {
      // Navigator.pushReplacement() → ganti halaman SplashScreen
      // dengan halaman LoginPage (tidak bisa kembali ke Splash lagi)
      Navigator.pushReplacement(
        context,
        MaterialPageRoute(builder: (context) => LoginPage()),
      );
    });
  }
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Center(child: Image.asset('assets/Logo.png', width: 150)),
    );
  }
}
