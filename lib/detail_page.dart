import 'package:flutter/material.dart';

class DetailPage extends StatelessWidget {
  final String doctorName;
  final String specialist;
  final String imagePath;
  final String schedule;
  final String biography;
  final double rating;
  final bool isFavorite;

  const DetailPage({
    super.key,
    required this.doctorName,
    required this.specialist,
    required this.imagePath,
    required this.schedule,
    required this.biography,
    required this.rating,
    required this.isFavorite,
  });

  Widget buildStarRating(double rating) {
    List<Widget> stars = [];

    for (int i = 1; i <= 5; i++) {
      if (rating >= i) {
        stars.add(const Icon(Icons.star, color: Colors.amber));
      } else if (rating >= i - 0.5) {
        stars.add(const Icon(Icons.star_half, color: Colors.amber));
      } else {
        stars.add(const Icon(Icons.star_border, color: Colors.amber));
      }
    }

    return Row(children: stars);
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(),

      body: Padding(
        padding: const EdgeInsets.all(20),

        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,

          children: [
            Container(
              height: 220,
              width: double.infinity,

              decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(20),

                image: DecorationImage(
                  image: AssetImage(imagePath),
                  fit: BoxFit.cover,
                ),
              ),
            ),

            const SizedBox(height: 20),

            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,

              children: [
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,

                    children: [
                      Text(
                        doctorName,
                        style: const TextStyle(
                          fontSize: 28,
                          fontWeight: FontWeight.bold,
                        ),
                      ),

                      Text(
                        specialist,
                        style: const TextStyle(
                          fontSize: 18,
                          color: Colors.grey,
                        ),
                      ),
                    ],
                  ),
                ),

                Icon(
                  isFavorite ? Icons.favorite : Icons.favorite_border,

                  color: Colors.red,
                  size: 35,
                ),
              ],
            ),

            const SizedBox(height: 25),

            const Text(
              "JADWAL PRAKTIK",
              style: TextStyle(fontSize: 24, fontWeight: FontWeight.bold),
            ),

            const SizedBox(height: 5),

            Text(schedule, style: const TextStyle(fontSize: 18)),

            const SizedBox(height: 25),

            const Text(
              "BIOGRAFI SINGKAT",
              style: TextStyle(fontSize: 24, fontWeight: FontWeight.bold),
            ),

            const SizedBox(height: 10),

            Text(biography, style: const TextStyle(fontSize: 18)),

            const SizedBox(height: 25),

            Row(
              children: [
                buildStarRating(rating),

                const SizedBox(width: 10),

                Text(
                  rating.toString(),
                  style: const TextStyle(
                    fontSize: 20,
                    fontWeight: FontWeight.bold,
                  ),
                ),
              ],
            ),

            const Spacer(),

            SizedBox(
              width: double.infinity,
              height: 60,

              child: ElevatedButton(
                style: ElevatedButton.styleFrom(backgroundColor: Colors.black),

                onPressed: () {
                  showDialog(
                    context: context,
                    barrierDismissible: false,

                    builder: (context) {
                      return Dialog(
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(20),
                        ),

                        child: Padding(
                          padding: const EdgeInsets.all(20),

                          child: Column(
                            mainAxisSize: MainAxisSize.min,

                            children: [
                              Container(
                                width: 80,
                                height: 80,

                                decoration: BoxDecoration(
                                  color: Colors.lightBlue.shade100,
                                  shape: BoxShape.circle,
                                ),

                                child: const Icon(
                                  Icons.calendar_month,
                                  size: 45,
                                  color: Colors.blue,
                                ),
                              ),

                              const SizedBox(height: 20),

                              const Text(
                                "Konfirmasi Janji Temu",
                                textAlign: TextAlign.center,

                                style: TextStyle(
                                  fontSize: 24,
                                  fontWeight: FontWeight.bold,
                                ),
                              ),

                              const SizedBox(height: 15),

                              Text(
                                "Ingin menjadwalkan\nkonsultasi dengan \n$doctorName?",
                                textAlign: TextAlign.center,

                                style: const TextStyle(fontSize: 18),
                              ),

                              const SizedBox(height: 30),

                              Row(
                                children: [
                                  Expanded(
                                    child: ElevatedButton(
                                      style: ElevatedButton.styleFrom(
                                        backgroundColor:
                                            Colors.lightBlue.shade100,

                                        shape: RoundedRectangleBorder(
                                          borderRadius: BorderRadius.circular(
                                            12,
                                          ),
                                        ),
                                      ),

                                      onPressed: () {
                                        Navigator.pop(context);
                                      },

                                      child: const Text(
                                        "Batal",
                                        style: TextStyle(
                                          color: Colors.black,
                                          fontWeight: FontWeight.bold,
                                        ),
                                      ),
                                    ),
                                  ),

                                  const SizedBox(width: 15),

                                  Expanded(
                                    child: ElevatedButton(
                                      style: ElevatedButton.styleFrom(
                                        backgroundColor: Colors.blue,

                                        shape: RoundedRectangleBorder(
                                          borderRadius: BorderRadius.circular(
                                            12,
                                          ),
                                        ),
                                      ),

                                      onPressed: () {
                                        Navigator.pop(context);
                                        Navigator.pop(context);
                                      },

                                      child: const Text(
                                        "OK",
                                        style: TextStyle(
                                          color: Colors.white,
                                          fontWeight: FontWeight.bold,
                                        ),
                                      ),
                                    ),
                                  ),
                                ],
                              ),
                            ],
                          ),
                        ),
                      );
                    },
                  );
                },

                child: const Text(
                  "Buat Janji Temu",
                  style: TextStyle(fontSize: 20, color: Colors.white),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
