import 'package:flutter/material.dart';

class Pertemuan1 extends StatelessWidget {
  const Pertemuan1({super.key});

  @override
  Widget build(BuildContext context) {

    return Scaffold(

      appBar: AppBar(
        title: const Text('Pertemuan 1'),
        backgroundColor: Colors.blueAccent,
      ),

      body: SingleChildScrollView(

        padding: const EdgeInsets.all(20),

        child: Column(

          crossAxisAlignment: CrossAxisAlignment.start,

          children: [

            const Text(

              "Pengenalan Android",

              style: TextStyle(
                fontSize: 30,
                fontWeight: FontWeight.bold,
                color: Colors.blueAccent,
              ),
            ),

            const SizedBox(height: 20),

            Container(

              padding: const EdgeInsets.all(15),

              decoration: BoxDecoration(
                color: Colors.blue.shade50,
                borderRadius: BorderRadius.circular(15),
              ),

              child: const Text(

                "Android adalah sistem operasi berbasis Linux yang digunakan pada perangkat mobile seperti smartphone dan tablet. Android dikembangkan oleh Google dan menjadi salah satu sistem operasi paling populer di dunia.",

                style: TextStyle(
                  fontSize: 18,
                  height: 1.6,
                ),
              ),
            ),

            const SizedBox(height: 25),

            const Text(

              "Fungsi Android",

              style: TextStyle(
                fontSize: 24,
                fontWeight: FontWeight.bold,
              ),
            ),

            const SizedBox(height: 15),

            buildPoint(
              "Menjalankan aplikasi mobile.",
            ),

            buildPoint(
              "Mempermudah komunikasi dan akses internet.",
            ),

            buildPoint(
              "Mendukung pengembangan aplikasi berbasis mobile.",
            ),

            buildPoint(
              "Menyediakan tampilan yang mudah digunakan.",
            ),

            const SizedBox(height: 25),

            const Text(

              "Kelebihan Android",

              style: TextStyle(
                fontSize: 24,
                fontWeight: FontWeight.bold,
              ),
            ),

            const SizedBox(height: 15),

            buildPoint(
              "Open source sehingga mudah dikembangkan.",
            ),

            buildPoint(
              "Memiliki banyak aplikasi di Play Store.",
            ),

            buildPoint(
              "Dapat digunakan di berbagai perangkat.",
            ),

            buildPoint(
              "Tampilan sederhana dan user friendly.",
            ),

            const SizedBox(height: 30),

            Container(

              padding: const EdgeInsets.all(15),

              decoration: BoxDecoration(
                color: Colors.orange.shade100,
                borderRadius: BorderRadius.circular(15),
              ),

              child: const Row(

                crossAxisAlignment: CrossAxisAlignment.start,

                children: [

                  Icon(
                    Icons.lightbulb,
                    color: Colors.orange,
                    size: 35,
                  ),

                  SizedBox(width: 10),

                  Expanded(

                    child: Text(

                      "Kesimpulan: Android sangat membantu dalam perkembangan teknologi mobile karena mempermudah aktivitas sehari-hari dan mendukung berbagai aplikasi modern.",

                      style: TextStyle(
                        fontSize: 16,
                        fontWeight: FontWeight.w500,
                        height: 1.5,
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }

  static Widget buildPoint(String text) {

    return Padding(

      padding: const EdgeInsets.only(bottom: 12),

      child: Row(

        crossAxisAlignment: CrossAxisAlignment.start,

        children: [

          const Icon(
            Icons.check_circle,
            color: Colors.green,
          ),

          const SizedBox(width: 10),

          Expanded(

            child: Text(
              text,
              style: const TextStyle(
                fontSize: 17,
              ),
            ),
          ),
        ],
      ),
    );
  }
}