import 'package:flutter/foundation.dart';

// Global list to store wishlist items
List<Map<String, dynamic>> globalWishlist = [];

// Helper function to check if an item is in wishlist
bool isInWishlist(String name) {
  return globalWishlist.any((item) => item['name'] == name || item['title'] == name);
}

// Helper function to toggle wishlist
void toggleWishlist(Map<String, dynamic> item) {
  final name = item['name'] ?? item['title'];
  if (isInWishlist(name)) {
    globalWishlist.removeWhere((w) => w['name'] == name || w['title'] == name);
  } else {
    globalWishlist.add(item);
  }
}
