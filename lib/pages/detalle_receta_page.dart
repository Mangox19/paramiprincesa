import 'package:flutter/material.dart';

class DetalleRecetaPage extends StatelessWidget {
  const DetalleRecetaPage({super.key});

  @override
  Widget build(BuildContext context) {
    final titulo = ModalRoute.of(context)!.settings.arguments as String;

    return Scaffold(
      backgroundColor: const Color(0xFFF8F8FA),
      appBar: AppBar(
        title: Text(titulo,
            style: const TextStyle(fontWeight: FontWeight.bold, color: Colors.black)),
        centerTitle: true,
        backgroundColor: Colors.transparent,
        elevation: 0,
        foregroundColor: Colors.black,
      ),

      body: Padding(
        padding: const EdgeInsets.all(18),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const Text("Ingredientes",
                style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold)),
            const SizedBox(height: 12),

            Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: const [
                Text("• 1 botella de Bebida sin Alcohol Sabor Fresa"),
                Text("• 1/2 limón exprimido"),
                Text("• Hielo picado"),
                Text("• Frutilla natural en trozos"),
                Text("• Azúcar al gusto"),
              ],
            ),

            const SizedBox(height: 22),
            const Text("Preparación",
                style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold)),
            const SizedBox(height: 10),
            const Text(
              "En un shaker mezcla todos los ingredientes con hielo. Agita bien y sirve en un vaso frío con rodajas de limón y fresas naturales.",
              style: TextStyle(fontSize: 16, color: Colors.black54, height: 1.5),
            ),

            const SizedBox(height: 70),
          ],
        ),
      ),

      bottomNavigationBar: Container(
        padding: const EdgeInsets.all(18),
        child: ElevatedButton(
          onPressed: () {
            Navigator.pushNamed(context, "/productos");
          },
          style: ElevatedButton.styleFrom(
            backgroundColor: const Color(0xFF7A4DFF),
            padding: const EdgeInsets.symmetric(vertical: 18),
            shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
          ),
          child: const Text(
            "Agregar ingredientes al carrito",
            style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
          ),
        ),
      ),
    );
  }
}
