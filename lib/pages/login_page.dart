import 'package:flutter/material.dart';
import 'package:tes_syklin_apps/pages/bottom_navbar.dart';
import 'package:tes_syklin_apps/themes/colors.dart';

class LoginPage extends StatelessWidget {
  const LoginPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: ListView(
        children: [
          // banner login
          Image.asset('assets/img-login.png'),
          const SizedBox(height: 40.0),
          // Judul / tagline aplikasi
          Text(
            'Laundry lebih mudah!',
            textAlign: TextAlign.center,
            style: TextStyle(fontSize: 24, color: secondaryColor),
          ),
          const SizedBox(height: 20.0),
          Padding(
            padding: EdgeInsetsGeometry.symmetric(horizontal: 20),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                // Username
                TextFormField(
                  decoration: InputDecoration(
                    hintText: 'Masukkan Username',
                    hintStyle: TextStyle(fontSize: 16, color: greyColor),
                    enabledBorder: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(
                        15,
                      ), // sudut border melengkung
                      borderSide: BorderSide(
                        color: greyColor,
                        width: 1,
                      ), // warna & ketebalan border
                    ),
                    // Border saat input sedang fokus (user mengetik)
                    focusedBorder: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(15),
                      borderSide: BorderSide(color: greyColor, width: 1),
                    ),
                  ),
                ),
                // Username
                const SizedBox(height: 20.0),
                // Password
                TextFormField(
                  decoration: InputDecoration(
                    suffixIcon: Image.asset('assets/icons/ic-eyes.png'),
                    hintText: 'Masukkan Password',
                    hintStyle: TextStyle(fontSize: 16, color: greyColor),
                    enabledBorder: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(
                        15,
                      ), // sudut border melengkung
                      borderSide: BorderSide(
                        color: greyColor,
                        width: 1,
                      ), // warna & ketebalan border
                    ),
                    // Border saat input sedang fokus (user mengetik)
                    focusedBorder: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(15),
                      borderSide: BorderSide(color: greyColor, width: 1),
                    ),
                  ),
                ),
                const SizedBox(height: 5.0),
                Align(
                  alignment: AlignmentGeometry.bottomRight,
                  child: Text(
                    'Lupa Password',
                    style: TextStyle(fontSize: 16, color: primaryColor),
                  ),
                ),
                // Password
                const SizedBox(height: 20.0),
                // button login
                SizedBox(
                  height: 50,
                  width: double.infinity,
                  child: TextButton(
                    style: TextButton.styleFrom(
                      backgroundColor: primaryColor,
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(
                          15,
                        ), // rounded corner
                      ),
                    ),
                    onPressed: () {
                      Navigator.push(
                        context,
                        MaterialPageRoute(builder: (context) => BottomNavbar()),
                      );
                    },
                    child: Text(
                      'Masuk',
                      style: TextStyle(fontSize: 16, color: whiteColor),
                    ),
                  ),
                ),
                // button login
                const SizedBox(height: 100.0),
                Align(
                  alignment: AlignmentGeometry.center,
                  child: Text.rich(
                    // Text.rich → dipakai kalau kita mau bikin teks dengan beberapa style berbeda
                    // dalam satu baris atau satu kalimat
                    TextSpan(
                      children: [
                        // Bagian pertama dari kalimat
                        TextSpan(
                          text: 'Belum punya akun? ', // teks biasa
                          style: TextStyle(
                            fontSize: 16,
                            color: secondaryColor, // warna abu-abu / sekunder
                          ),
                        ),

                        // Bagian kedua dari kalimat (teks "Daftar")
                        TextSpan(
                          text: 'Daftar',
                          style: TextStyle(
                            fontSize: 16,
                            color: primaryColor, // warna hijau (utama)
                            fontWeight:
                                FontWeight.w600, // lebih tebal (semi-bold)
                          ),
                        ),
                      ],
                    ),
                    // textAlign: TextAlign.center,
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
