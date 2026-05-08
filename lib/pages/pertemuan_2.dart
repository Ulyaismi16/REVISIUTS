import 'package:flutter/material.dart';


class Pertemuan2 extends StatefulWidget {
  const Pertemuan2({super.key});

  @override
  State<Pertemuan2> createState() => _Pertemuan2State();
}

class _Pertemuan2State extends State<Pertemuan2> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Pertemuan 2'),
        backgroundColor: Colors.blueAccent,
      ),
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            const Icon(
              Icons.account_circle,
              size: 100,
              color: Colors.blueAccent,
            ),
            const SizedBox(height: 10),
            const Text(
              'Hello, Ulya',
              style: TextStyle(
                fontSize: 24,
                fontWeight: FontWeight.bold,
              ),
            ),
            const SizedBox(height: 10),
            ElevatedButton(
              onPressed: () {
                ScaffoldMessenger.of(context).showSnackBar(
                  const SnackBar(content: Text('Halo ada apa!')),
                );
              },
              child: const Text('Click Me'),
            ),
          ],
        ),
      ),
    );
  }
}