import 'package:cloud_firestore/cloud_firestore.dart';
import '../models/order.dart' as model;

class OrderService {
  final CollectionReference _orders =
      FirebaseFirestore.instance.collection('pedidos');

  final CollectionReference _expressQueue =
      FirebaseFirestore.instance.collection('cola_pedidos_express');

  /// Crear pedido en Firestore
  Future<String> placeOrder(model.Order order) async {
    final docRef = await _orders.add(order.toMap());

    if (order.tipoEntrega == 'express') {
      await _expressQueue.add({
        'pedido_id': docRef.id,
        'prioridad': 1,
        'horaSolicitud': Timestamp.now(),
        'direccion': order.direccion,
      });
    }

    return docRef.id;
  }

  Stream<List<Map<String, dynamic>>> streamOrdersForUser(String uid) {
    return _orders
        .where('usuario_id', isEqualTo: uid)
        .snapshots()
        .map((QuerySnapshot snap) {
          return snap.docs.map((doc) {
            final data = doc.data() as Map<String, dynamic>;
            data['id'] = doc.id;
            return data;
          }).toList();
        });
  }

  Stream<List<Map<String, dynamic>>> streamExpressQueue() {
    return _expressQueue
        .orderBy('prioridad', descending: true)
        .snapshots()
        .map((QuerySnapshot snap) {
          return snap.docs.map((doc) {
            final data = doc.data() as Map<String, dynamic>;
            data['id'] = doc.id;
            return data;
          }).toList();
        });
  }
}
