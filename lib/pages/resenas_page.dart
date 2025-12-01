import 'package:flutter/material.dart';
import '../services/review_service.dart';
import '../models/review.dart';

class ResenasPage extends StatelessWidget {
  const ResenasPage({super.key});

  @override
  Widget build(BuildContext context) {
    // ⭐ Lista de reseñas falsas si Firebase está vacío
    final List<Review> dummyReviews = [
      Review(
        id: "x1",
        usuarioId: "U001",
        productoId: "P001",
        nombreUsuario: "Carlos Mendoza",
        comentario: "Excelente servicio y sabor espectacular! 🍹",
        calificacion: 5,
        fecha: DateTime.now(),
      ),
      Review(
        id: "x2",
        usuarioId: "U002",
        productoId: "P001",
        nombreUsuario: "Valeria López",
        comentario: "Me encantó, llegó súper rápido! 🚚✨",
        calificacion: 4,
        fecha: DateTime.now(),
      ),
      Review(
        id: "x3",
        usuarioId: "U003",
        productoId: "P001",
        nombreUsuario: "José Herrera",
        comentario: "Buen sabor, pero podrían mejorar la presentación.",
        calificacion: 3,
        fecha: DateTime.now(),
      ),
      Review(
        id: "x4",
        usuarioId: "U004",
        productoId: "P001",
        nombreUsuario: "Ana Castillo",
        comentario: "Sabor único y refrescante, recomendado 😍",
        calificacion: 5,
        fecha: DateTime.now(),
      ),
      Review(
        id: "x5",
        usuarioId: "U005",
        productoId: "P001",
        nombreUsuario: "Luis Torres",
        comentario: "Buena relación calidad-precio. Volveré a pedir 👍",
        calificacion: 4,
        fecha: DateTime.now(),
      ),
    ];

    return Scaffold(
      backgroundColor: const Color(0xFFF8F8FA),
      appBar: AppBar(
        title: const Text(
          "Reseñas",
          style: TextStyle(fontWeight: FontWeight.bold, color: Colors.black),
        ),
        centerTitle: true,
        backgroundColor: Colors.transparent,
        elevation: 0,
        foregroundColor: Colors.black,
      ),

      body: StreamBuilder<List<Review>>(
        stream: ReviewService().streamAllReviews(),
        builder: (context, snapshot) {
          if (snapshot.connectionState == ConnectionState.waiting) {
            return const Center(child: CircularProgressIndicator());
          }

          final reviews = (snapshot.hasData && snapshot.data!.isNotEmpty)
              ? snapshot.data!
              : dummyReviews;

          return ListView.builder(
            padding: const EdgeInsets.all(18),
            itemCount: reviews.length,
            itemBuilder: (_, i) {
              final r = reviews[i];

              return Container(
                margin: const EdgeInsets.only(bottom: 14),
                padding: const EdgeInsets.all(16),
                decoration: BoxDecoration(
                  color: Colors.white,
                  borderRadius: BorderRadius.circular(20),
                  boxShadow: [
                    BoxShadow(
                      color: Colors.black12.withOpacity(0.06),
                      blurRadius: 8,
                      offset: const Offset(0, 4),
                    )
                  ],
                ),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      r.nombreUsuario,
                      style: const TextStyle(
                        fontWeight: FontWeight.bold,
                        fontSize: 18,
                      ),
                    ),
                    const SizedBox(height: 6),
                    Text(
                      r.comentario,
                      style: const TextStyle(color: Colors.black87),
                    ),
                    const SizedBox(height: 8),
                    Row(
                      children: List.generate(
                        5,
                        (index) => Icon(
                          index < r.calificacion
                              ? Icons.star
                              : Icons.star_border,
                          color: Colors.amber,
                        ),
                      ),
                    ),
                  ],
                ),
              );
            },
          );
        },
      ),
    );
  }
}
