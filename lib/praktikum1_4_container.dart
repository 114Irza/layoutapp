import 'package:flutter/material.dart';

class Praktikum14Container extends StatelessWidget {
  const Praktikum14Container({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Praktikum 1.4 - Container')),
      body: Center(
        child: Container(
          width: 250,
          height: 150,
          alignment: Alignment.center,
          decoration: BoxDecoration(
            color: Colors.blue.shade100,
            borderRadius: BorderRadius.circular(16),
            boxShadow: const [
              BoxShadow(color: Colors.black26, blurRadius: 6),
            ],
          ),
          child: const Text(
            'Ini adalah Container',
            style: TextStyle(fontSize: 18),
          ),
        ),
      ),
    );
  }
}
