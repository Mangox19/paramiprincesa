import 'package:flutter/material.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
import '../models/product.dart';

class CatalogProvider extends ChangeNotifier {
  List<Product> _items = [];

  List<Product> get items => _items;

  Future<void> fetchProducts() async {
    try {
      final snap =
          await FirebaseFirestore.instance.collection('productos').get();

      _items = snap.docs.map((doc) {
        return Product.fromMap(
          doc.id,
          doc.data() as Map<String, dynamic>,
        );
      }).toList();

      notifyListeners();
    } catch (e) {
      print("❌ Error cargando productos: $e");
    }
  }

  // Buscar producto por ID (nullable)
  Product? findById(String id) {
    try {
      return _items.firstWhere((prod) => prod.id == id);
    } catch (_) {
      return null;
    }
  }

  /// Convertir link de Drive a imagen directa
  String convertirEnlaceDriveADirecto(String url) {
    final regExp = RegExp(r'/d/([a-zA-Z0-9_-]+)');
    final match = regExp.firstMatch(url);

    if (match != null) {
      final id = match.group(1);
      return "https://drive.google.com/uc?export=view&id=$id";
    }
    return url;
  }
}
