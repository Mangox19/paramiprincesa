import 'package:cloud_firestore/cloud_firestore.dart';
import '../models/product.dart';

class ProductService {
  final CollectionReference _col =
      FirebaseFirestore.instance.collection('productos');

  /// ------- STREAM EN TIEMPO REAL -------
  Stream<List<Product>> streamProducts() {
    return _col
        .where('activo', isEqualTo: true)
        .orderBy('precio', descending: false)
        .snapshots()
        .map((snap) {
      return snap.docs
          .map((doc) => Product.fromMap(doc.id, doc.data() as Map<String, dynamic>))
          .toList();
    });
  }

  /// ------- OBTENER PRODUCTO POR ID -------
  Future<Product?> getProduct(String id) async {
    try {
      final doc = await _col.doc(id).get();
      if (!doc.exists) return null;
      return Product.fromMap(doc.id, doc.data() as Map<String, dynamic>);
    } catch (e) {
      print("❌ Error obteniendo producto: $e");
      return null;
    }
  }

  /// ------- CREAR PRODUCTO -------
  Future<String?> createProduct(Product p) async {
    try {
      final doc = await _col.add(p.toMap());
      print("✔ Producto creado con ID: ${doc.id}");
      return doc.id;
    } catch (e) {
      print("❌ Error creando producto: $e");
      return null;
    }
  }

  /// ------- ACTUALIZAR PRODUCTO -------
  Future<bool> updateProduct(Product p) async {
    try {
      await _col.doc(p.id).update(p.toMap());
      print("✔ Producto actualizado");
      return true;
    } catch (e) {
      print("❌ Error actualizando producto: $e");
      return false;
    }
  }

  /// ------- ELIMINAR PRODUCTO -------
  Future<bool> deleteProduct(String id) async {
    try {
      await _col.doc(id).delete();
      print("🗑 Producto eliminado");
      return true;
    } catch (e) {
      print("❌ Error eliminando producto: $e");
      return false;
    }
  }

  /// ------- BUSCAR PRODUCTOS POR CATEGORIA -------
  Stream<List<Product>> streamByCategory(String categoria) {
    return _col
        .where('categoria', isEqualTo: categoria)
        .where('activo', isEqualTo: true)
        .orderBy('precio')
        .snapshots()
        .map((snap) =>
            snap.docs.map((d) => Product.fromMap(d.id, d.data() as Map<String, dynamic>)).toList());
  }
}
