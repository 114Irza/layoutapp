import 'package:flutter/material.dart';

class Praktikum13Spacing extends StatelessWidget {
  const Praktikum13Spacing({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Praktikum 1.3 - Spacing')),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          children: const [
            Text('Teks Pertama'),
            SizedBox(height: 30),
            Text('Teks Kedua'),
            SizedBox(height: 30),
            Text('Teks Ketiga'),
          ],
        ),
      ),
    );
  }
}
