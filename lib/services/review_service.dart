import 'package:cloud_firestore/cloud_firestore.dart';
import '../models/review.dart';

class ReviewService {
  final _col = FirebaseFirestore.instance.collection('resenas');

  /// Obtener reseñas de un producto específico
  Stream<List<Review>> streamReviewsForProduct(String productId) {
    return _col
        .where('producto_id', isEqualTo: productId)
        .snapshots()
        .map((snap) =>
            snap.docs.map((d) => Review.fromMap(d.data(), d.id)).toList());
  }

  /// Obtener todas las reseñas
  Stream<List<Review>> streamAllReviews() {
    return _col.snapshots().map(
          (snap) =>
              snap.docs.map((d) => Review.fromMap(d.data(), d.id)).toList(),
        );
  }

  /// Agregar reseña
  Future<void> addReview(Review r) async {
    await _col.add(r.toMap());
  }
}
