import 'package:flutter/material.dart';
import '../services/order_service.dart';

class DeliveryProvider extends ChangeNotifier {
  final OrderService _service = OrderService();
  List<Map<String, dynamic>> expressQueue = [];

  DeliveryProvider() {
    _service.streamExpressQueue().listen((list) {
      expressQueue = list;
      notifyListeners();
    });
  }
}
