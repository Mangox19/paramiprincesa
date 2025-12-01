class Product {
  final String id;
  final String nombre;
  final String categoria;
  final double precio;
  final String imagen;

  Product({
    required this.id,
    required this.nombre,
    required this.categoria,
    required this.precio,
    required this.imagen,
  });

  factory Product.fromMap(String id, Map<String, dynamic> map) {
    // Convertir "s/1.5" → 1.5
    double parsedPrice = 0;
    if (map['precio'] != null) {
      final cleanPrice = map['precio'].toString().replaceAll(RegExp(r'[^\d.]'), '');
      parsedPrice = double.tryParse(cleanPrice) ?? 0;
    }

    return Product(
      id: id,
      nombre: map['nombre'] ?? '',
      categoria: map['categoria'] ?? '',
      precio: parsedPrice,
      imagen: map['imagen'] ?? '',
    );
  }

  Map<String, dynamic> toMap() {
    return {
      'nombre': nombre,
      'categoria': categoria,
      'precio': precio,
      'imagen': imagen,
    };
  }
}

