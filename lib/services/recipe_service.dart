import 'package:cloud_firestore/cloud_firestore.dart';
import '../models/recipe.dart';

class RecipeService {
  final _col = FirebaseFirestore.instance.collection('recetas');

  Future<List<Recipe>> getRecipesByIds(List<String> ids) async {
    if (ids.isEmpty) return [];
    final q = await _col.where(FieldPath.documentId, whereIn: ids).get();
    return q.docs.map((d) => Recipe.fromMap(d.id, d.data())).toList();
  }

  Stream<List<Recipe>> streamAll() {
    return _col.snapshots().map((snap) => snap.docs.map((d) => Recipe.fromMap(d.id, d.data())).toList());
  }

  Future<void> createRecipe(Map<String, dynamic> data) async {
    await _col.add(data);
  }
}
