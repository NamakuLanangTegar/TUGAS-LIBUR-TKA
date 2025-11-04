import 'package:flutter/material.dart';
import '../widgets/bottom_navbar.dart';

class HomePage extends StatelessWidget {
  const HomePage({super.key});

  final List<Map<String, dynamic>> services = const [
    {'icon': Icons.home_repair_service, 'label': 'Tukang Bangunan'},
    {'icon': Icons.electrical_services, 'label': 'Tukang Listrik'},
    {'icon': Icons.plumbing, 'label': 'Tukang Ledeng'},
    {'icon': Icons.format_paint, 'label': 'Tukang Cat'},
    {'icon': Icons.grass, 'label': 'Tukang Taman'},
    {'icon': Icons.cleaning_services, 'label': 'Tukang Bersih'},
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("Perlu Tukang"),
        backgroundColor: const Color(0xFF1565C0),
        foregroundColor: Colors.white,
      ),
      body: ListView(
        padding: const EdgeInsets.all(16),
        children: [
          Container(
            height: 150,
            decoration: BoxDecoration(
              color: const Color(0xFFBBDEFB),
              borderRadius: BorderRadius.circular(12),
              image: const DecorationImage(
                image: AssetImage('assets/banner.jpg'),
                fit: BoxFit.cover,
              ),
            ),
            alignment: Alignment.bottomLeft,
            padding: const EdgeInsets.all(16),
            child: const Text(
              "Temukan Tukang Terbaik untuk Membantumu!",
              style: TextStyle(
                color: Colors.white,
                fontWeight: FontWeight.bold,
                fontSize: 16,
                shadows: [
                  Shadow(color: Colors.black26, offset: Offset(1, 1))
                ],
              ),
            ),
          ),
          const SizedBox(height: 20),
          const Text(
            "Layanan Tersedia",
            style: TextStyle(fontSize: 18, fontWeight: FontWeight.w600),
          ),
          const SizedBox(height: 10),
          GridView.builder(
            shrinkWrap: true,
            physics: const NeverScrollableScrollPhysics(),
            itemCount: services.length,
            gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
              crossAxisCount: 3,
              childAspectRatio: 0.8,
              mainAxisSpacing: 12,
              crossAxisSpacing: 12,
            ),
            itemBuilder: (context, index) {
              final item = services[index];
              return Container(
                decoration: BoxDecoration(
                  color: Colors.white,
                  borderRadius: BorderRadius.circular(12),
                  boxShadow: const [
                    BoxShadow(
                        color: Colors.black12, blurRadius: 4, offset: Offset(0, 2))
                  ],
                ),
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Icon(item['icon'], color: const Color(0xFF1565C0), size: 36),
                    const SizedBox(height: 8),
                    Text(item['label'], textAlign: TextAlign.center),
                  ],
                ),
              );
            },
          ),
        ],
      ),
      bottomNavigationBar: const BottomNavbar(selectedIndex: 0),
    );
  }
}
