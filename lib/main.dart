import 'package:flutter/material.dart';

import 'praktikum1_1_column.dart';
import 'praktikum1_2_row.dart';
import 'praktikum1_3_spacing.dart';
import 'praktikum1_4_container.dart';
import 'praktikum1_5_expanded.dart';
import 'praktikum1_6_mini_project.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        colorSchemeSeed: Colors.blue,
        useMaterial3: true,
      ),
      home: const Dashboard(),
    );
  }
}

class Dashboard extends StatefulWidget {
  const Dashboard({super.key});

  @override
  State<Dashboard> createState() => _DashboardState();
}

class _DashboardState extends State<Dashboard> {
  bool animate = false;

  @override
  void initState() {
    super.initState();
    Future.delayed(const Duration(milliseconds: 300), () {
      setState(() => animate = true);
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Praktikum 1 – Dasar Layout Flutter'),
        centerTitle: true,
      ),
      body: ListView(
        padding: const EdgeInsets.all(16),
        children: [
          // Header animasi
          AnimatedOpacity(
            duration: const Duration(milliseconds: 800),
            opacity: animate ? 1 : 0,
            child: Column(
              children: const [
                Icon(Icons.dashboard, size: 80, color: Colors.blue),
                SizedBox(height: 8),
                Text(
                  'Dashboard Praktikum',
                  style: TextStyle(fontSize: 22, fontWeight: FontWeight.bold),
                ),
                Text(
                  'Dasar Layout Flutter',
                  style: TextStyle(color: Colors.black54),
                ),
              ],
            ),
          ),

          const SizedBox(height: 24),

          _menu(context, '1.1 Column', Icons.view_agenda, const Praktikum11Column()),
          _menu(context, '1.2 Row', Icons.view_week, const Praktikum12Row()),
          _menu(context, '1.3 Spacing', Icons.space_bar, const Praktikum13Spacing()),
          _menu(context, '1.4 Container', Icons.crop_square, const Praktikum14Container()),
          _menu(context, '1.5 Expanded', Icons.dashboard_customize, const Praktikum15Expanded()),
          _menu(context, '1.6 Mini Project', Icons.assignment, const Praktikum16MiniProject()),
        ],
      ),
    );
  }

  Widget _menu(BuildContext context, String title, IconData icon, Widget page) {
    return Card(
      elevation: 4,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(14)),
      child: ListTile(
        leading: Icon(icon, color: Colors.blue),
        title: Text(title, style: const TextStyle(fontWeight: FontWeight.w600)),
        trailing: const Icon(Icons.arrow_forward_ios),
        onTap: () {
          Navigator.push(
            context,
            MaterialPageRoute(builder: (_) => page),
          );
        },
      ),
    );
  }
}
