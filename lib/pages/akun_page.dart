import 'package:flutter/material.dart';
import '../widgets/bottom_navbar.dart';

class AkunPage extends StatefulWidget {
  const AkunPage({super.key});

  @override
  State<AkunPage> createState() => _AkunPageState();
}

class _AkunPageState extends State<AkunPage> {
  String nama = "alicia";
  String email = "aliciakheng@gmail.com";
  String phone = "0823-4567-8901";
  bool isEditing = false;

  final TextEditingController _namaCtrl = TextEditingController();
  final TextEditingController _emailCtrl = TextEditingController();
  final TextEditingController _phoneCtrl = TextEditingController();

  @override
  void initState() {
    super.initState();
    _namaCtrl.text = nama;
    _emailCtrl.text = email;
    _phoneCtrl.text = phone;
  }

  void _toggleEdit() {
    setState(() {
      if (isEditing) {
        nama = _namaCtrl.text;
        email = _emailCtrl.text;
        phone = _phoneCtrl.text;
      }
      isEditing = !isEditing;
    });
  }

  Widget _buildMenuItem(IconData icon, String title, {Color? color}) {
    return ListTile(
      leading: Icon(icon, color: color ?? Colors.black54),
      title: Text(title),
      trailing: const Icon(Icons.chevron_right, color: Colors.black38),
      onTap: () {},
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.grey[100],
      appBar: AppBar(
        title: const Text("Akun Saya"),
        backgroundColor: Colors.white,
        foregroundColor: Colors.black87,
        elevation: 0.5,
        actions: [
          IconButton(
            icon: Icon(isEditing ? Icons.check : Icons.edit),
            onPressed: _toggleEdit,
          )
        ],
      ),
      body: ListView(
        children: [
          Container(
            color: Colors.white,
            padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 20),
            child: Row(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const CircleAvatar(
                  radius: 35,
                  backgroundImage: AssetImage('assets/profile.jpg'),
                ),
                const SizedBox(width: 16),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      isEditing
                          ? TextField(
                              controller: _namaCtrl,
                              style: const TextStyle(
                                  fontSize: 18, fontWeight: FontWeight.w600),
                              decoration: const InputDecoration(
                                labelText: "Nama Lengkap",
                                isDense: true,
                                border: UnderlineInputBorder(),
                              ),
                            )
                          : Text(
                              nama,
                              style: const TextStyle(
                                  fontSize: 18, fontWeight: FontWeight.w600),
                            ),
                      const SizedBox(height: 6),
                      isEditing
                          ? TextField(
                              controller: _emailCtrl,
                              style: const TextStyle(fontSize: 14),
                              decoration: const InputDecoration(
                                labelText: "Email",
                                isDense: true,
                                border: UnderlineInputBorder(),
                              ),
                            )
                          : Text(email,
                              style: const TextStyle(
                                  color: Colors.black54, fontSize: 14)),
                      const SizedBox(height: 4),
                      isEditing
                          ? TextField(
                              controller: _phoneCtrl,
                              style: const TextStyle(fontSize: 14),
                              keyboardType: TextInputType.phone,
                              decoration: const InputDecoration(
                                labelText: "Nomor HP",
                                isDense: true,
                                border: UnderlineInputBorder(),
                              ),
                            )
                          : Text(phone,
                              style: const TextStyle(
                                  color: Colors.black54, fontSize: 14)),
                    ],
                  ),
                ),
                TextButton(
                  onPressed: _toggleEdit,
                  style: TextButton.styleFrom(
                    backgroundColor: const Color(0xFF1565C0),
                    foregroundColor: Colors.white,
                    padding:
                        const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
                    shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(8)),
                  ),
                  child: Text(isEditing ? "Simpan" : "Edit"),
                ),
              ],
            ),
          ),

          const SizedBox(height: 10),

          Container(
            color: Colors.white,
            child: Column(
              children: [
                _buildMenuItem(Icons.lock_outline, "Ubah Password"),
                const Divider(height: 0),
                _buildMenuItem(Icons.description_outlined, "Ketentuan Layanan"),
                const Divider(height: 0),
                _buildMenuItem(Icons.privacy_tip_outlined, "Kebijakan Privasi"),
                const Divider(height: 0),
                _buildMenuItem(Icons.phone_android_outlined, "Whatsapp Admin"),
              ],
            ),
          ),

          const SizedBox(height: 10),

          Container(
            color: Colors.white,
            child: Column(
              children: [
                _buildMenuItem(Icons.logout, "Keluar", color: Colors.red),
              ],
            ),
          ),

          const SizedBox(height: 30),

          const Center(
            child: Text(
              "Version 1.1.1",
              style: TextStyle(color: Colors.black45, fontSize: 13),
            ),
          ),
          const SizedBox(height: 20),
        ],
      ),
      bottomNavigationBar: const BottomNavbar(selectedIndex: 2),
    );
  }
}
