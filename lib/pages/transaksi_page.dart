import 'package:flutter/material.dart';
import '../widgets/bottom_navbar.dart';

class TransaksiPage extends StatelessWidget {
  const TransaksiPage({super.key});

  final List<Map<String, String>> transaksi = const [
    {'judul': 'Perbaikan Listrik', 'status': 'Selesai'},
    {'judul': 'Cat Rumah', 'status': 'Menunggu Konfirmasi'},
    {'judul': 'Bersih Taman', 'status': 'Dalam Proses'},
  ];

  Color _statusColor(String status) {
    switch (status) {
      case 'Selesai':
        return Colors.green;
      case 'Menunggu Konfirmasi':
        return Colors.orange;
      default:
        return Colors.blue;
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("Transaksi Saya"),
        backgroundColor: const Color(0xFF1565C0),
        foregroundColor: Colors.white,
      ),
      body: ListView.builder(
        itemCount: transaksi.length,
        itemBuilder: (context, index) {
          final item = transaksi[index];
          return Card(
            margin: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
            child: ListTile(
              leading: const Icon(Icons.work_outline),
              title: Text(item['judul']!),
              trailing: Text(
                item['status']!,
                style: TextStyle(
                  color: _statusColor(item['status']!),
                  fontWeight: FontWeight.w600,
                ),
              ),
            ),
          );
        },
      ),
      bottomNavigationBar: const BottomNavbar(selectedIndex: 1),
    );
  }
}
