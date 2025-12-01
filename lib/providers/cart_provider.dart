import 'package:flutter/material.dart';
import '../models/cart_item.dart';
import '../models/product.dart';

class CartProvider extends ChangeNotifier {
  final Map<String, CartItem> _items = {};

  Map<String, CartItem> get items => _items;

  double get total {
    return _items.values.fold(0, (sum, item) => sum + item.subtotal);
  }

  int get count => _items.values.fold(0, (sum, item) => sum + item.cantidad);

  /// AGREGAR PRODUCTO AL CARRITO
  void addToCart(Product product) {
    if (_items.containsKey(product.id)) {
      _items[product.id]!.cantidad++;
    } else {
      _items[product.id] = CartItem(
        idProducto: product.id,
        nombre: product.nombre,
        imagen: product.imagen,
        cantidad: 1,
        precio: product.precio,
      );
    }
    notifyListeners();
  }

  /// ELIMINAR UN PRODUCTO
  void remove(String id) {
    _items.remove(id);
    notifyListeners();
  }

  /// SUMAR CANTIDAD
  void increase(String id) {
    _items[id]!.cantidad++;
    notifyListeners();
  }

  /// RESTAR CANTIDAD
  void decrease(String id) {
    if (_items[id]!.cantidad > 1) {
      _items[id]!.cantidad--;
    } else {
      _items.remove(id);
    }
    notifyListeners();
  }

  /// Vaciar carrito
  void clear() {
    _items.clear();
    notifyListeners();
  }
}
