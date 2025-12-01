import 'package:flutter/material.dart';

class DeliveriesPage extends StatelessWidget {
  const DeliveriesPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF8F8FA),

      appBar: AppBar(
        title: const Text(
          "Mis Pedidos",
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
          _pedidoCard(
            context,
            estado: "Preparando pedido",
            fecha: "Hoy • 3:50 PM",
            progreso: 0.35,
            color: Colors.orangeAccent,
            icon: Icons.restaurant,
          ),

          _pedidoCard(
            context,
            estado: "En camino",
            fecha: "Hoy • 2:10 PM",
            progreso: 0.70,
            color: Color(0xFF7A4DFF),
            icon: Icons.delivery_dining_rounded,
          ),

          _pedidoCard(
            context,
            estado: "Entregado",
            fecha: "Ayer • 8:15 PM",
            progreso: 1.0,
            color: Colors.green,
            icon: Icons.check_circle,
          ),
        ],
      ),
    );
  }

  Widget _pedidoCard(
    BuildContext context, {
    required String estado,
    required String fecha,
    required double progreso,
    required Color color,
    required IconData icon,
  }) {
    return AnimatedContainer(
      duration: const Duration(milliseconds: 300),
      margin: const EdgeInsets.only(bottom: 18),
      padding: const EdgeInsets.all(18),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(22),
        boxShadow: [
          BoxShadow(
            color: Colors.black12.withOpacity(0.08),
            blurRadius: 10,
            offset: const Offset(0, 4),
          )
        ],
      ),

      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Icon(icon, size: 36, color: color),
              const SizedBox(width: 12),
              Expanded(
                child: Text(
                  estado,
                  style: const TextStyle(
                    fontSize: 20,
                    fontWeight: FontWeight.bold,
                  ),
                ),
              )
            ],
          ),

          const SizedBox(height: 8),
          Text(fecha, style: const TextStyle(color: Colors.black54)),

          const SizedBox(height: 18),
          LinearProgressIndicator(
            value: progreso,
            minHeight: 10,
            borderRadius: BorderRadius.circular(10),
            backgroundColor: Colors.grey.withOpacity(0.2),
            valueColor: AlwaysStoppedAnimation(color),
          ),

          const SizedBox(height: 14),
          Align(
            alignment: Alignment.centerRight,
            child: TextButton(
              onPressed: () {},
              child: const Text(
                "Ver detalle →",
                style: TextStyle(
                  fontWeight: FontWeight.bold,
                  color: Color(0xFF7A4DFF),
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}
