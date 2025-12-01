class Recipe {
  final String id;
  final String titulo;
  final String pasos;
  final String imagen;
  final List<String> productosRelacionados;

  Recipe({
    required this.id,
    required this.titulo,
    required this.pasos,
    required this.imagen,
    required this.productosRelacionados,
  });

  factory Recipe.fromMap(String id, Map<String, dynamic> map) {
    return Recipe(
      id: id,
      titulo: map['titulo'] ?? '',
      pasos: map['pasos'] ?? '',
      imagen: map['imagen'] ?? '',
      productosRelacionados: List<String>.from(map['productos_relacionados'] ?? []),
    );
  }
}
