import 'package:flutter/material.dart';
import '../models/order.dart';
import '../services/order_service.dart';

class OrderProvider extends ChangeNotifier {
  final OrderService _service = OrderService();

  List<OrderItem> items = [];
  bool express = false;
  DateTime? scheduledDate;
  String address = '';

  void addProduct(String productId, double price) {
    final idx = items.indexWhere((i) => i.idProducto == productId);
    if (idx >= 0) {
      items[idx] = OrderItem(idProducto: items[idx].idProducto, cantidad: items[idx].cantidad + 1, precioUnitario: items[idx].precioUnitario);
    } else {
      items.add(OrderItem(idProducto: productId, cantidad: 1, precioUnitario: price));
    }
    notifyListeners();
  }

  void removeProduct(String productId) {
    items.removeWhere((i) => i.idProducto == productId);
    notifyListeners();
  }

  void toggleExpress(bool v) {
    express = v;
    notifyListeners();
  }

  void schedule(DateTime d) {
    scheduledDate = d;
    notifyListeners();
  }

  double get total => items.fold(0, (s, i) => s + i.precioUnitario * i.cantidad);

  Future<String> placeOrder(String uid) async {
    final order = Order(
      id: '',
      usuarioId: uid,
      items: items,
      total: total,
      tipoEntrega: express ? 'express' : (scheduledDate != null ? 'programado' : 'normal'),
      fechaProgramada: scheduledDate,
      direccion: address,
      fechaPedido: DateTime.now(),
    );
    final id = await _service.placeOrder(order);
    items.clear();
    express = false;
    scheduledDate = null;
    address = '';
    notifyListeners();
    return id;
  }
}
