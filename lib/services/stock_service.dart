import 'package:cloud_firestore/cloud_firestore.dart';
import '../models/stock.dart';

class StockService {
  final _col = FirebaseFirestore.instance.collection('stock');

  Stream<List<Stock>> streamAll() {
    return _col.snapshots().map((snap) => snap.docs.map((d) => Stock.fromMap(d.id, d.data())).toList());
  }

  Future<void> updateStock(String id, Map<String, dynamic> data) async {
    await _col.doc(id).update(data);
  }

  Future<void> addStock(Map<String, dynamic> data) async {
    await _col.add(data);
  }
}
