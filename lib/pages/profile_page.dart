import 'package:flutter/material.dart';

class ProfilePage extends StatelessWidget {
  const ProfilePage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF8F8FA),

      appBar: AppBar(
        title: const Text(
          "Mi Perfil",
          style: TextStyle(fontWeight: FontWeight.bold, color: Colors.black),
        ),
        centerTitle: true,
        backgroundColor: Colors.transparent,
        elevation: 0,
        foregroundColor: Colors.black,
      ),

      body: ListView(
        padding: const EdgeInsets.all(18),
        children: [
          _header(),

          const SizedBox(height: 24),
          const Text(
            "Configuración",
            style: TextStyle(fontSize: 20, fontWeight: FontWeight.w700),
          ),
          const SizedBox(height: 12),

          _optionTile(Icons.edit, "Editar Perfil", () {}),
          _optionTile(Icons.location_on, "Direcciones de entrega", () {}),
          _optionTile(Icons.receipt_long, "Historial de pedidos", () {}),
          _optionTile(Icons.notifications, "Notificaciones", () {}),
          _optionTile(Icons.help_outline, "Centro de ayuda", () {}),

          const SizedBox(height: 32),
          _logoutButton(context),
        ],
      ),
    );
  }

  Widget _header() {
    return Container(
      padding: const EdgeInsets.all(22),
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(26),
        gradient: const LinearGradient(
          colors: [Color(0xFF7A4DFF), Color(0xFFB44DFF)],
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
        ),
        boxShadow: [
          BoxShadow(
            blurRadius: 14,
            offset: const Offset(0, 4),
            color: Colors.black12.withOpacity(0.25),
          ),
        ],
      ),
      child: Column(
        children: [
          const CircleAvatar(
            radius: 48,
            backgroundImage: NetworkImage(
              "https://i.pinimg.com/736x/4f/70/ad/4f70ad351f8dbcbdeb18f0d33bd44a14.jpg",
            ),
          ),
          const SizedBox(height: 14),
          const Text(
            "Sheila Karol Suárez",
            style: TextStyle(
                fontSize: 22, fontWeight: FontWeight.bold, color: Colors.white),
          ),
          const SizedBox(height: 4),
          const Text(
            "sheila.suarez@bebidasya.com",
            style: TextStyle(color: Colors.white70, fontSize: 15),
          ),
        ],
      ),
    );
  }

  Widget _optionTile(IconData icon, String title, VoidCallback onTap) {
    return Container(
      margin: const EdgeInsets.only(bottom: 14),
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(18),
        boxShadow: [
          BoxShadow(
              blurRadius: 10,
              color: Colors.black12.withOpacity(0.08),
              offset: const Offset(0, 4))
        ],
      ),
      child: Row(
        children: [
          Icon(icon, size: 28, color: const Color(0xFF7A4DFF)),
          const SizedBox(width: 12),
          Expanded(
            child: Text(
              title,
              style: const TextStyle(fontSize: 18, fontWeight: FontWeight.w600),
            ),
          ),
          const Icon(Icons.arrow_forward_ios, size: 18, color: Colors.black54),
        ],
      ),
    );
  }

  Widget _logoutButton(BuildContext context) {
    return ElevatedButton(
      onPressed: () {
        // FirebaseAuth.instance.signOut();
        Navigator.pop(context);
      },
      style: ElevatedButton.styleFrom(
        backgroundColor: Colors.redAccent,
        padding: const EdgeInsets.symmetric(vertical: 16),
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(18)),
      ),
      child: const Text(
        "Cerrar sesión",
        style: TextStyle(fontWeight: FontWeight.bold, fontSize: 18),
      ),
    );
  }
}
