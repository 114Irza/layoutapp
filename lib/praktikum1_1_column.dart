import 'package:flutter/material.dart';

class Praktikum11Column extends StatelessWidget {
  const Praktikum11Column({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Praktikum 1.1 - Column'),
        centerTitle: true,
      ),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Judul
            const Text(
              'Layout Column',
              style: TextStyle(
                fontSize: 26,
                fontWeight: FontWeight.bold,
              ),
            ),
            const SizedBox(height: 8),

            const Text(
              'Column digunakan untuk menyusun widget secara vertikal.',
              style: TextStyle(fontSize: 16, color: Colors.black54),
            ),

            const SizedBox(height: 24),

            // Card Item 1
            _buildItem(
              icon: Icons.check_circle,
              color: Colors.blue,
              title: 'Item 1',
              subtitle: 'Widget pertama dalam Column',
            ),

            const SizedBox(height: 12),

            // Card Item 2
            _buildItem(
              icon: Icons.star,
              color: Colors.orange,
              title: 'Item 2',
              subtitle: 'Widget kedua dalam Column',
            ),

            const SizedBox(height: 12),

            // Card Item 3
            _buildItem(
              icon: Icons.favorite,
              color: Colors.red,
              title: 'Item 3',
              subtitle: 'Widget ketiga dalam Column',
            ),
          ],
        ),
      ),
    );
  }

  // Widget Item Card
  Widget _buildItem({
    required IconData icon,
    required Color color,
    required String title,
    required String subtitle,
  }) {
    return Card(
      elevation: 4,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(12),
      ),
      child: ListTile(
        leading: Icon(icon, color: color, size: 32),
        title: Text(
          title,
          style: const TextStyle(fontWeight: FontWeight.bold),
        ),
        subtitle: Text(subtitle),
      ),
    );
  }
}
