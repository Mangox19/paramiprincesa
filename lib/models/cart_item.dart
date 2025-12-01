class CartItem {
  final String idProducto;
  final String nombre;
  final String imagen;
  int cantidad;
  final double precio;

  CartItem({
    required this.idProducto,
    required this.nombre,
    required this.imagen,
    required this.cantidad,
    required this.precio,
  });

  double get subtotal => cantidad * precio;
}
