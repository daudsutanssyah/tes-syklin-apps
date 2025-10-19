import 'package:flutter/material.dart';
import 'package:tes_syklin_apps/themes/colors.dart';

class HomePage extends StatelessWidget {
  const HomePage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: ListView(
        padding: EdgeInsets.symmetric(horizontal: 20, vertical: 45),
        children: [
          Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                'Selamat Datang!',
                style: TextStyle(
                  fontSize: 18,
                  fontWeight: FontWeight.w600, // semi-bold
                  color: secondaryColor, // pakai warna tema sekunder
                ),
              ),
              // Teks 2: "Mau dibantu apa hari ini?"
              Text(
                'Mau dibantu apa hari ini?',
                style: TextStyle(
                  fontSize: 16,
                  fontWeight: FontWeight.w600,
                  color: greyColor, // pakai warna abu-abu
                ),
              ),
              const SizedBox(height: 20.0),
              // banner home
              Stack(
                children: [
                  // Background image
                  Image.asset(
                    'assets/img-cta.png',
                    width: double.infinity,
                    fit: BoxFit.cover,
                  ),

                  // Tulisan & hiasan
                  Positioned(
                    top: 70,
                    left: 15,
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          'Cucian Numpuk\nbikin pusing?',
                          style: TextStyle(
                            fontSize: 16,
                            fontWeight: FontWeight.w700,
                            color: Colors.white,
                          ),
                        ),
                        SizedBox(height: 6),
                        Container(
                          padding: EdgeInsets.symmetric(
                            horizontal: 10,
                            vertical: 4,
                          ),
                          decoration: BoxDecoration(
                            color: Colors.white,
                            borderRadius: BorderRadius.circular(6),
                          ),
                          child: Text(
                            'Ayo Cuci!',
                            style: TextStyle(
                              fontSize: 12,
                              fontWeight: FontWeight.w500,
                              color: primaryColor,
                            ),
                          ),
                        ),
                      ],
                    ),
                  ),
                ],
              ),
              // banner home
              const SizedBox(height: 20.0),
              // layanan
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  // laundry
                  Column(
                    children: [
                      Container(
                        width: 60,
                        height: 60,
                        decoration: BoxDecoration(
                          border: Border.all(color: lightGrayColor, width: 1),
                          borderRadius: BorderRadius.circular(10),
                        ),
                        child: Center(
                          child: Image.asset(
                            'assets/laundry.png',
                            width: 32,
                            height: 32,
                          ),
                        ),
                      ),
                      SizedBox(height: 10),
                      Text(
                        'Laundry',
                        textAlign: TextAlign.center,
                        style: TextStyle(
                          fontSize: 12,
                          fontWeight: FontWeight.w600,
                          color: greyColor,
                        ),
                      ),
                    ],
                  ),
                  // laundry
                  //  dry clean
                  Column(
                    children: [
                      Container(
                        width: 60,
                        height: 60,
                        decoration: BoxDecoration(
                          border: Border.all(color: lightGrayColor, width: 1),
                          borderRadius: BorderRadius.circular(10),
                        ),
                        child: Center(
                          child: Image.asset(
                            'assets/img-dryclean.png',
                            width: 32,
                            height: 32,
                          ),
                        ),
                      ),
                      SizedBox(height: 10),
                      Text(
                        'Dry Clean',
                        textAlign: TextAlign.center,
                        style: TextStyle(
                          fontSize: 12,
                          fontWeight: FontWeight.w600,
                          color: greyColor,
                        ),
                      ),
                    ],
                  ),
                  // dry clean
                  // setrika
                  Column(
                    children: [
                      Container(
                        width: 60,
                        height: 60,
                        decoration: BoxDecoration(
                          border: Border.all(color: lightGrayColor, width: 1),
                          borderRadius: BorderRadius.circular(10),
                        ),
                        child: Center(
                          child: Image.asset(
                            'assets/setrika.png',
                            width: 32,
                            height: 32,
                          ),
                        ),
                      ),
                      SizedBox(height: 10),
                      Text(
                        'Setrika',
                        textAlign: TextAlign.center,
                        style: TextStyle(
                          fontSize: 12,
                          fontWeight: FontWeight.w600,
                          color: greyColor,
                        ),
                      ),
                    ],
                  ),
                  // setrika
                  // lainnya
                  Column(
                    children: [
                      Container(
                        width: 60,
                        height: 60,
                        decoration: BoxDecoration(
                          border: Border.all(color: lightGrayColor, width: 1),
                          borderRadius: BorderRadius.circular(10),
                        ),
                        child: Center(
                          child: Image.asset(
                            'assets/img-lainnya.png',
                            width: 32,
                            height: 32,
                          ),
                        ),
                      ),
                      SizedBox(height: 10),
                      Text(
                        'Lainnya',
                        textAlign: TextAlign.center,
                        style: TextStyle(
                          fontSize: 12,
                          fontWeight: FontWeight.w600,
                          color: greyColor,
                        ),
                      ),
                    ],
                  ),
                  // lainnya
                ],
              ),
              // layanan
              const SizedBox(height: 20.0),
              Text(
                'Rekomendasi',
                style: TextStyle(
                  fontSize: 18,
                  fontWeight: FontWeight.w600,
                  color: greyColor,
                ),
              ),
              const SizedBox(
                height: 10.0,
              ),
              // drycleaning
              Stack(
                children: [
                  Image.asset('assets/img-drycleaning.png'),
                  Positioned(
                    bottom: 16,
                    left: 13,
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          'Dry Cleaning',
                          style: TextStyle(
                            fontSize: 24,
                            fontWeight: FontWeight.w600,
                            color: whiteColor,
                          ),
                        ),
                        Text(
                          'IDR 10000 | Kg',
                          style: TextStyle(fontSize: 20, color: whiteColor),
                        ),
                      ],
                    ),
                  ),
                ],
              ),
              // dry cleaning
              const SizedBox(
                height: 10.0,
              ),
              // setrika
              Stack(
                children: [
                  Image.asset('assets/img-setrika.png'),
                  Positioned(
                    bottom: 16,
                    left: 13,
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          'Setrika',
                          style: TextStyle(
                            fontSize: 24,
                            fontWeight: FontWeight.w600,
                            color: whiteColor,
                          ),
                        ),
                        Text(
                          'IDR 5000 | Kg',
                          style: TextStyle(fontSize: 20, color: whiteColor),
                        ),
                      ],
                    ),
                  ),
                ],
              ),
              // setrika
            ],
          ),
        ],
      ),
    );
  }
}
