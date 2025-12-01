import 'package:cloud_firestore/cloud_firestore.dart';
import '../models/pack.dart';

class PackService {
  final _col = FirebaseFirestore.instance.collection('packs');

  Stream<List<Pack>> streamPacks() {
    return _col.snapshots().map((snap) => snap.docs.map((d) => Pack.fromMap(d.id, d.data())).toList());
  }

  Future<String> createPack(Pack p) async {
    final doc = await _col.add(p.toMap());
    return doc.id;
  }

  Future<void> updatePack(Pack p) async {
    await _col.doc(p.id).update(p.toMap());
  }

  Future<void> deletePack(String id) async {
    await _col.doc(id).delete();
  }
}
