class StockLot {
  final String lote;
  final int cantidad;
  final DateTime fechaCaducidad;

  StockLot({
    required this.lote,
    required this.cantidad,
    required this.fechaCaducidad,
  });

  factory StockLot.fromMap(Map<String, dynamic> map) {
    return StockLot(
      lote: map['lote'] ?? '',
      cantidad: (map['cantidad'] ?? 0),
      fechaCaducidad: DateTime.parse(map['fecha_caducidad']),
    );
  }

  Map<String, dynamic> toMap() => {
        'lote': lote,
        'cantidad': cantidad,
        'fecha_caducidad': fechaCaducidad.toIso8601String(),
      };
}

class Stock {
  final String id;
  final String productoId;
  final int stockActual;
  final List<StockLot> lotes;

  Stock({
    required this.id,
    required this.productoId,
    required this.stockActual,
    required this.lotes,
  });

  factory Stock.fromMap(String id, Map<String, dynamic> map) {
    final lotes = (map['lotes'] as List<dynamic>? ?? [])
        .map((e) => StockLot.fromMap(Map<String, dynamic>.from(e)))
        .toList();
    return Stock(
      id: id,
      productoId: map['producto_id'] ?? '',
      stockActual: (map['stock_actual'] ?? 0),
      lotes: lotes,
    );
  }
}
