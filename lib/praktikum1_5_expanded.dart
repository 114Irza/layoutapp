import 'package:flutter/material.dart';

class Praktikum15Expanded extends StatelessWidget {
  const Praktikum15Expanded({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Praktikum 1.5 - Expanded')),
      body: Column(
        children: [
          Expanded(
            child: Container(
              color: Colors.red,
              child: const Center(child: Text('Bagian 1')),
            ),
          ),
          Expanded(
            child: Container(
              color: Colors.green,
              child: const Center(child: Text('Bagian 2')),
            ),
          ),
          Expanded(
            child: Container(
              color: Colors.blue,
              child: const Center(child: Text('Bagian 3')),
            ),
          ),
        ],
      ),
    );
  }
}
