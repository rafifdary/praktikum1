import 'package:flutter/material.dart';
import 'detail_page.dart';

class HomePage extends StatelessWidget {
  const HomePage({super.key});

  Widget doctorMenu(
    BuildContext context, {

    required String doctorName,
    required String specialist,
    required String imagePath,
    required String schedule,
    required String biography,
    required double rating,
    required bool isFavorite,
    required IconData icon,
  }) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 15),

      child: InkWell(
        onTap: () {
          Navigator.push(
            context,

            MaterialPageRoute(
              builder: (context) => DetailPage(
                doctorName: doctorName,
                specialist: specialist,
                imagePath: imagePath,
                schedule: schedule,
                biography: biography,
                rating: rating,
                isFavorite: isFavorite,
              ),
            ),
          );
        },

        child: Container(
          padding: const EdgeInsets.all(18),

          decoration: BoxDecoration(
            color: Colors.blue.shade100,
            borderRadius: BorderRadius.circular(15),
          ),

          child: Row(
            children: [
              Icon(icon),

              const SizedBox(width: 15),

              Text(
                specialist,
                style: const TextStyle(
                  fontSize: 20,
                  fontWeight: FontWeight.bold,
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("HealthHub"), centerTitle: true),

      body: Padding(
        padding: const EdgeInsets.all(20),

        child: SingleChildScrollView(
          child: Column(
            children: [
              Stack(
                children: [
                  Container(
                    height: 170,
                    width: double.infinity,

                    decoration: BoxDecoration(
                      borderRadius: BorderRadius.circular(20),

                      image: const DecorationImage(
                        image: AssetImage('assets/images/banner.jpeg'),
                        fit: BoxFit.cover,
                      ),
                    ),
                  ),

                  Container(
                    height: 170,

                    decoration: BoxDecoration(
                      borderRadius: BorderRadius.circular(20),
                      color: Colors.black.withOpacity(0.25),
                    ),
                  ),

                  const Positioned(
                    left: 20,
                    top: 35,

                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,

                      children: [
                        Text(
                          "HealthHub:",
                          style: TextStyle(
                            color: Colors.white,
                            fontSize: 28,
                            fontWeight: FontWeight.bold,
                          ),
                        ),

                        SizedBox(height: 5),

                        Text(
                          "Your health partner",
                          style: TextStyle(
                            color: Colors.white,
                            fontSize: 18,
                            fontWeight: FontWeight.w500,
                          ),
                        ),
                      ],
                    ),
                  ),
                ],
              ),

              const SizedBox(height: 30),

              doctorMenu(
                context,

                doctorName: "dr. Nico Saputra",
                specialist: "Dokter Umum",
                imagePath: "assets/images/dokter3.jpg",
                schedule: "Senin - Kamis, 08.00 - 14.00",

                biography:
                    "Dokter umum berpengalaman dengan pelayanan ramah dan profesional.",

                rating: 4.6,
                isFavorite: false,
                icon: Icons.medical_services,
              ),

              doctorMenu(
                context,

                doctorName: "drg. Citra Lestari",
                specialist: "Dokter Gigi",
                imagePath: "assets/images/dokter2.jpg",
                schedule: "Selasa - Sabtu, 09.00 - 15.00",

                biography:
                    "Dokter gigi profesional spesialis ortodonti dan estetika gigi.",

                rating: 4.8,
                isFavorite: false,
                icon: Icons.masks,
              ),

              doctorMenu(
                context,

                doctorName: "dr. Ahmad Hidayat",
                specialist: "Dokter Anak",
                imagePath: "assets/images/dokter1.jpg",
                schedule: "Senin - Jumat, 08.00 - 17.00",

                biography:
                    "Dokter spesialis anak dengan pengalaman lebih dari 10 tahun.",

                rating: 4.5,
                isFavorite: false,
                icon: Icons.child_care,
              ),

              doctorMenu(
                context,

                doctorName: "drh. Siti Fatimah",
                specialist: "Dokter Hewan",
                imagePath: "assets/images/dokter4.jpg",
                schedule: "Setiap Hari, 10.00 - 18.00",

                biography:
                    "Dokter hewan spesialis hewan peliharaan kecil dan eksotis.",

                rating: 4.7,
                isFavorite: false,
                icon: Icons.pets,
              ),
            ],
          ),
        ),
      ),
    );
  }
}
