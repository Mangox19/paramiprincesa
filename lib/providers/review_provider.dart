import 'package:flutter/material.dart';

class ReviewProvider extends ChangeNotifier {
  final List<Map<String, dynamic>> reviews = [];

  void addReview(Map<String, dynamic> review) {
    reviews.add(review);
    notifyListeners();
  }
}
