class OrderItem {
  final String idProducto;
  final int cantidad;
  final double precioUnitario;

  OrderItem({
    required this.idProducto,
    required this.cantidad,
    required this.precioUnitario,
  });

  Map<String, dynamic> toMap() => {
        'idProducto': idProducto,
        'cantidad': cantidad,
        'precioUnitario': precioUnitario,
      };
}

class Order {
  /// id puede ser null al crear el pedido, Firestore le genera uno
  final String? id;
  final String usuarioId;
  final List<OrderItem> items;
  final double total;
  /// normal | express | programado
  final String tipoEntrega;
  /// solo se usa si es programado
  final DateTime? fechaProgramada;
  final String direccion;
  /// pendiente | enCamino | entregado
  final String estado;
  final DateTime fechaPedido;

  Order({
    this.id,
    required this.usuarioId,
    required this.items,
    required this.total,
    required this.tipoEntrega,
    this.fechaProgramada,
    required this.direccion,
    this.estado = 'pendiente',
    required this.fechaPedido,
  });

  Map<String, dynamic> toMap() => {
        'usuario_id': usuarioId,
        'items': items.map((i) => i.toMap()).toList(),
        'total': total,
        'tipo_entrega': tipoEntrega,
        'fecha_programada': fechaProgramada?.toIso8601String(),
        'direccion_entrega': direccion,
        'estado': estado,
        'fecha_pedido': fechaPedido.toIso8601String(),
      };
}
