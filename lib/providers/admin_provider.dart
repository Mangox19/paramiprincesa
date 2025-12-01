import 'package:flutter/material.dart';
import '../services/pack_service.dart';
import '../services/product_service.dart';

class AdminProvider extends ChangeNotifier {
  final PackService _packService = PackService();
  final ProductService _productService = ProductService();

  // Packs stream
  Stream get packsStream => _packService.streamPacks();

  Future<void> createProduct(Map<String, dynamic> data) async {
    await _productService.createProduct(data as dynamic);
    notifyListeners();
  }
}
