import 'package:flutter/material.dart';

class RecetasPage extends StatelessWidget {
  const RecetasPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF8F8FA),

      appBar: AppBar(
        title: const Text(
          "Recetas de Coctelería",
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
          _recetaCard(
            context,
            titulo: "Mocktail de Fresa & Limón",
            descripcion:
                "Refrescante, dulce y cítrico. Perfecto para celebraciones y tardes soleadas.",
            imagen:
                "https://images.pexels.com/photos/1267358/pexels-photo-1267358.jpeg",
          ),
          _recetaCard(
            context,
            titulo: "Blue Tropical Punch",
            descripcion:
                "Delicioso trago sin alcohol con notas tropicales y espuma ligera.",
            imagen:
                "https://images.pexels.com/photos/3184183/pexels-photo-3184183.jpeg",
          ),
          _recetaCard(
            context,
            titulo: "Piña Colada Mocktail",
            descripcion:
                "Cremoso, dulce y tropical. Ideal para eventos en verano.",
            imagen:
                "https://images.pexels.com/photos/260922/pexels-photo-260922.jpeg",
          ),
        ],
      ),
    );
  }

  Widget _recetaCard(
    BuildContext context, {
    required String titulo,
    required String descripcion,
    required String imagen,
  }) {
    return Container(
      margin: const EdgeInsets.only(bottom: 20),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(22),
        boxShadow: [
          BoxShadow(
              blurRadius: 12,
              color: Colors.black12.withOpacity(0.08),
              offset: const Offset(0, 4))
        ],
      ),
      child: Column(
        children: [
          ClipRRect(
            borderRadius: const BorderRadius.vertical(top: Radius.circular(22)),
            child: Image.network(imagen, height: 230, width: double.infinity, fit: BoxFit.cover),
          ),
          Padding(
            padding: const EdgeInsets.all(18),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(titulo,
                    style: const TextStyle(
                        fontSize: 22, fontWeight: FontWeight.bold)),
                const SizedBox(height: 10),
                Text(descripcion,
                    style: const TextStyle(
                        fontSize: 16, color: Colors.black54, height: 1.4)),
                const SizedBox(height: 18),
                SizedBox(
                  width: double.infinity,
                  child: ElevatedButton(
                    onPressed: () =>
                        Navigator.pushNamed(context, "/detalleReceta", arguments: titulo),
                    style: ElevatedButton.styleFrom(
                      backgroundColor: const Color(0xFF7A4DFF),
                      padding: const EdgeInsets.symmetric(vertical: 14),
                      shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(16)),
                    ),
                    child: const Text(
                      "Ver receta",
                      style:
                          TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
                    ),
                  ),
                )
              ],
            ),
          )
        ],
      ),
    );
  }
}
