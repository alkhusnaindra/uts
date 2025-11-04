import 'package:flutter/material.dart';

class HomePage extends StatelessWidget {
  const HomePage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Halaman Utama'),
        actions: [
          IconButton(
            icon: const Icon(Icons.logout),
            onPressed: () {
              Navigator.pushReplacementNamed(context, '/login');
            },
          ),
        ],
      ),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.center,
          children: [
            // Baris pertama: Menu 1 & Menu 2
            Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                // Menu 1
                _buildMenuCard(
                  context,
                  icon: Icons.menu_book,
                  color: Colors.blue,
                  text: 'Menu 1',
                  route: '/menu1',
                ),
                const SizedBox(width: 20),
                // Menu 2
                _buildMenuCard(
                  context,
                  icon: Icons.list_alt,
                  color: Colors.green,
                  text: 'Menu 2',
                  route: '/menu2',
                ),
              ],
            ),
            const SizedBox(height: 20),
            // Baris kedua: Menu 3
            Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                _buildMenuCard(
                  context,
                  icon: Icons.calculate,
                  color: Colors.orange,
                  text: 'Menu 3',
                  route: '/menu3',
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }

  // Widget untuk membuat kartu menu agar tidak perlu ulang-ulang
  Widget _buildMenuCard(BuildContext context,
      {required IconData icon,
      required Color color,
      required String text,
      required String route}) {
    return Card(
      elevation: 5,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
      child: InkWell(
        onTap: () {
          Navigator.pushNamed(context, route);
        },
        borderRadius: BorderRadius.circular(16),
        child: Container(
          width: 150,
          height: 150,
          padding: const EdgeInsets.all(16),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Icon(icon, size: 50, color: color),
              const SizedBox(height: 10),
              Text(text, style: const TextStyle(fontSize: 18)),
            ],
          ),
        ),
      ),
    );
  }
}
