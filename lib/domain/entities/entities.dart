// TODO Implement this library.// TODO Implement this library.// TODO Implement this library.import 'dart:ui' show Color;
import 'package:flutter/material.dart';
const kDefaultDescription =
    'Sportswear is no longer under culture, it is no longer indie or cobbled '
    'together as it once was. Sport is fashion today. The top is oversized in '
    'fit and style, may need to size down.';

class ColorOption {
  final String id;
  final String name;
  final Color color;
  const ColorOption({required this.id, required this.name, required this.color});
}

class Review {
  final String id;
  final String author;
  final String avatar;
  final String time;
  final String text;
  final double rating;
  const Review({
    required this.id,
    required this.author,
    this.avatar = '',
    required this.time,
    required this.text,
    this.rating = 5,
  });
}

class Product {
  final String id;
  final String name;
  final String category;
  final String currency;
  final String image;
  final String description;
  final double price;
  final double rating;
  final int ratingCount;
  final int reviewCount;
  final List<String> gallery;
  final List<ColorOption> colors;
  final List<String> sizes;
  final Map<String, bool> sizeAvailability;
  final String selectedSize;
  final int selectedColor;
  final List<int> ratingBreakdown; // procente pentru 5,4,3,2,1 stele
  final List<Review> reviews;

  const Product({
    required this.id,
    required this.name,
    required this.price,
    required this.image,
    this.category = 'women',
    this.currency = 'USD',
    this.description = kDefaultDescription,
    this.rating = 4.5,
    this.ratingCount = 40,
    this.reviewCount = 0,
    this.gallery = const [],
    this.colors = const [
      ColorOption(id: 'black', name: 'Black', color: Color(0xFF1A1A1C)),
      ColorOption(id: 'grey', name: 'Grey', color: Color(0xFF9B9BA3)),
      ColorOption(id: 'beige', name: 'Beige', color: Color(0xFFE2C3A8)),
    ],
    this.sizes = const ['S', 'M', 'L'],
    this.sizeAvailability = const {},
    this.selectedSize = 'L',
    this.selectedColor = 0,
    this.ratingBreakdown = const [60, 25, 10, 3, 2],
    this.reviews = const [],
  });

  String get thumb => image;
  List<String> get images => gallery.isEmpty ? [image] : gallery;
  bool isSizeAvailable(String s) => sizeAvailability[s] ?? true;
}

class CategoryItem {
  final String id;
  final String name;
  final bool selected;
  const CategoryItem(
      {required this.id, required this.name, required this.selected});
}

class HeroBanner {
  final String id;
  final String title;
  final String image;
  final int slides;
  const HeroBanner(
      {required this.id,
        required this.title,
        required this.image,
        required this.slides});
}

class PromoCard {
  final String id;
  final String label;
  final String title;
  final String image;
  const PromoCard(
      {required this.id,
        required this.label,
        required this.title,
        required this.image});
}

/// Raspunsul endpoint-ului /feed (pagina Home).
class StoreFeed {
  final String storeName;
  final List<CategoryItem> categories;
  final HeroBanner hero;
  final List<Product> featured;
  final PromoCard newCollection;
  final List<Product> recommended;
  final List<PromoCard> topCollections;
  final List<PromoCard> categoryPromos;

  const StoreFeed({
    required this.storeName,
    required this.categories,
    required this.hero,
    required this.featured,
    required this.newCollection,
    required this.recommended,
    required this.topCollections,
    required this.categoryPromos,
  });

  /// Toate produsele din feed, fara duplicate.
  List<Product> get allProducts {
    final map = <String, Product>{};
    for (final p in [...featured, ...recommended]) {
      map.putIfAbsent(p.id, () => p);
    }
    return map.values.toList();
  }
}

/// Raspunsul endpoint-ului /feed/details (pagina de produs).
class ProductDetails {
  final Product product;
  final List<Product> similar;
  final bool isFavorite;
  const ProductDetails({
    required this.product,
    required this.similar,
    required this.isFavorite,
  });
}

class CartItem {
  final Product product;
  final int colorIndex;
  final String size;
  final int qty;

  const CartItem({
    required this.product,
    required this.colorIndex,
    required this.size,
    this.qty = 1,
  });

  String get key => '${product.id}|$colorIndex|$size';
  double get total => product.price * qty;

  CartItem copyWith({int? qty}) => CartItem(
    product: product,
    colorIndex: colorIndex,
    size: size,
    qty: qty ?? this.qty,
  );
}