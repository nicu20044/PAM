import 'dart:ui' show Color;

import '../../domain/entities/entities.dart';

/// Modelele EXTIND entitatile si adauga serializare/deserializare JSON.
class ColorOptionModel extends ColorOption {
  const ColorOptionModel(
      {required super.id, required super.name, required super.color});

  factory ColorOptionModel.fromJson(Map<String, dynamic> json) {
    final hex = (json['value'] as String).replaceFirst('#', '');
    return ColorOptionModel(
      id: json['id'] as String,
      name: json['name'] as String,
      color: Color(int.parse(hex, radix: 16) | 0xFF000000),
    );
  }

  Map<String, dynamic> toJson() => {
    'id': id,
    'name': name,
    'value':
    '#${(color.value & 0xFFFFFF).toRadixString(16).padLeft(6, '0').toUpperCase()}',
  };
}

class ReviewModel extends Review {
  const ReviewModel({
    required super.id,
    required super.author,
    required super.avatar,
    required super.time,
    required super.text,
    required super.rating,
  });

  factory ReviewModel.fromJson(Map<String, dynamic> json) => ReviewModel(
    id: json['id'] as String,
    author: json['author'] as String,
    avatar: (json['avatarUrl'] ?? '') as String,
    time: json['createdAtLabel'] as String,
    text: json['text'] as String,
    rating: (json['rating'] as num).toDouble(),
  );

  Map<String, dynamic> toJson() => {
    'id': id,
    'author': author,
    'avatarUrl': avatar,
    'createdAtLabel': time,
    'text': text,
    'rating': rating,
  };
}

class ProductModel extends Product {
  const ProductModel({
    required super.id,
    required super.name,
    required super.price,
    required super.image,
    super.currency,
    super.description,
    super.rating,
    super.ratingCount,
    super.reviewCount,
    super.gallery,
    super.colors,
    super.sizes,
    super.sizeAvailability,
    super.selectedSize,
    super.selectedColor,
    super.ratingBreakdown,
    super.reviews,
  });

  /// Produs "scurt", ca in listele din /feed si "similarProducts".
  factory ProductModel.fromJson(Map<String, dynamic> json) => ProductModel(
    id: json['id'] as String,
    name: json['name'] as String,
    price: (json['price'] as num).toDouble(),
    currency: (json['currency'] ?? 'USD') as String,
    image: json['imageUrl'] as String,
  );

  /// Produs "complet", ca in /feed/details.
  factory ProductModel.fromDetailsJson(Map<String, dynamic> json) {
    final colors = (json['availableColors'] as List)
        .map((c) => ColorOptionModel.fromJson(c as Map<String, dynamic>))
        .toList();
    final selected = colors.indexWhere((c) => c.id == json['selectedColor']);

    return ProductModel(
      id: json['id'] as String,
      name: json['name'] as String,
      price: (json['price'] as num).toDouble(),
      currency: (json['currency'] ?? 'USD') as String,
      image: json['mainImageUrl'] as String,
      gallery: List<String>.from(json['galleryImageUrls'] as List? ?? const []),
      rating: (json['rating'] as num).toDouble(),
      ratingCount: (json['ratingCount'] as num).toInt(),
      reviewCount: (json['reviewCount'] as num).toInt(),
      description: (json['description'] ?? kDefaultDescription) as String,
      colors: colors,
      selectedColor: selected < 0 ? 0 : selected,
      sizes: List<String>.from(json['availableSizes'] as List),
      selectedSize: (json['selectedSize'] ?? 'L') as String,
      sizeAvailability: (json['sizeAvailability'] as Map<String, dynamic>)
          .map((k, v) => MapEntry(k, v as bool)),
      ratingBreakdown: (json['ratingBreakdown'] as List)
          .map((e) => (e['percentage'] as num).toInt())
          .toList(),
      reviews: (json['reviews'] as List)
          .map((r) => ReviewModel.fromJson(r as Map<String, dynamic>))
          .toList(),
    );
  }

  /// Serializare (obiect -> JSON), forma scurta.
  Map<String, dynamic> toJson() => {
    'id': id,
    'name': name,
    'price': price,
    'currency': currency,
    'imageUrl': image,
  };
}