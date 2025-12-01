class Pack {
  final String id;
  final String nombre;
  final String descripcion;
  final List<Map<String, dynamic>> productosIncluidos; // {idProducto, cantidad}
  final double precioPack;
  final bool activo;

  Pack({
    required this.id,
    required this.nombre,
    required this.descripcion,
    required this.productosIncluidos,
    required this.precioPack,
    this.activo = true,
  });

  factory Pack.fromMap(String id, Map<String, dynamic> map) {
    return Pack(
      id: id,
      nombre: map['nombre'] ?? '',
      descripcion: map['descripcion'] ?? '',
      productosIncluidos: List<Map<String, dynamic>>.from(map['productosIncluidos'] ?? []),
      precioPack: (map['precioPack'] ?? 0).toDouble(),
      activo: map['activo'] ?? true,
    );
  }

  Map<String, dynamic> toMap() => {
        'nombre': nombre,
        'descripcion': descripcion,
        'productosIncluidos': productosIncluidos,
        'precioPack': precioPack,
        'activo': activo,
      };
}
