import 'package:cloud_firestore/cloud_firestore.dart';

class Review {
  final String id;
  final String usuarioId;
  final String productoId;
  final String nombreUsuario;
  final String comentario;
  final int calificacion;
  final DateTime fecha;

  Review({
    required this.id,
    required this.usuarioId,
    required this.productoId,
    required this.nombreUsuario,
    required this.comentario,
    required this.calificacion,
    required this.fecha,
  });

  factory Review.fromMap(Map<String, dynamic> map, String id) {
    return Review(
      id: id,
      usuarioId: map['usuario_id'] ?? '',
      productoId: map['producto_id'] ?? '',
      nombreUsuario: map['nombre_usuario'] ?? '',
      comentario: map['comentario'] ?? '',
      calificacion: map['calificacion'] ?? 0,
      fecha: map['fecha'] != null
          ? (map['fecha'] as Timestamp).toDate()
          : DateTime.now(),
    );
  }

  Map<String, dynamic> toMap() {
    return {
      'usuario_id': usuarioId,
      'producto_id': productoId,
      'nombre_usuario': nombreUsuario,
      'comentario': comentario,
      'calificacion': calificacion,
      'fecha': fecha,
    };
  }
}
