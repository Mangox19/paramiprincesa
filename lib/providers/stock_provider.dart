import 'package:flutter/material.dart';
import '../services/stock_service.dart';
import '../models/stock.dart';

class StockProvider extends ChangeNotifier {
  final StockService _service = StockService();
  List<Stock> stocks = [];

  StockProvider() {
    _service.streamAll().listen((list) {
      stocks = list;
      notifyListeners();
    });
  }

  List<StockLot> soonToExpire(int days) {
    final cutoff = DateTime.now().add(Duration(days: days));
    List<StockLot> out = [];
    for (final s in stocks) {
      out.addAll(s.lotes.where((l) => l.fechaCaducidad.isBefore(cutoff)));
    }
    return out;
  }
}
