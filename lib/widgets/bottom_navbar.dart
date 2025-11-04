import 'package:flutter/material.dart';
import '../pages/home_page.dart';
import '../pages/transaksi_page.dart';
import '../pages/akun_page.dart';

class BottomNavbar extends StatelessWidget {
  final int selectedIndex;
  const BottomNavbar({super.key, required this.selectedIndex});

  void _onItemTapped(BuildContext context, int index) {
    Widget page;
    switch (index) {
      case 0:
        page = const HomePage();
        break;
      case 1:
        page = const TransaksiPage();
        break;
      case 2:
        page = const AkunPage();
        break;
      default:
        page = const HomePage();
    }
    Navigator.pushReplacement(
      context,
      MaterialPageRoute(builder: (_) => page),
    );
  }

  @override
  Widget build(BuildContext context) {
    return BottomNavigationBar(
      currentIndex: selectedIndex,
      onTap: (index) => _onItemTapped(context, index),
      selectedItemColor: const Color(0xFF1565C0),
      items: const [
        BottomNavigationBarItem(icon: Icon(Icons.home), label: 'Beranda'),
        BottomNavigationBarItem(icon: Icon(Icons.receipt), label: 'Transaksi'),
        BottomNavigationBarItem(icon: Icon(Icons.person), label: 'Akun'),
      ],
    );
  }
}
