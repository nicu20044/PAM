import '../../domain/entities/entities.dart';
import 'product_model.dart';

List<T> _list<T>(dynamic raw, T Function(Map<String, dynamic>) parse) =>
    (raw as List).map((e) => parse(e as Map<String, dynamic>)).toList();

class CategoryModel extends CategoryItem {
  const CategoryModel(
      {required super.id, required super.name, required super.selected});

  factory CategoryModel.fromJson(Map<String, dynamic> json) => CategoryModel(
    id: json['id'] as String,
    name: json['name'] as String,
    selected: (json['selected'] ?? false) as bool,
  );

  Map<String, dynamic> toJson() =>
      {'id': id, 'name': name, 'selected': selected};
}

class HeroBannerModel extends HeroBanner {
  const HeroBannerModel({
    required super.id,
    required super.title,
    required super.image,
    required super.slides,
  });

  factory HeroBannerModel.fromJson(Map<String, dynamic> json) =>
      HeroBannerModel(
        id: json['id'] as String,
        title: json['title'] as String,
        image: json['imageUrl'] as String,
        slides: (json['slides'] as num?)?.toInt() ?? 1,
      );
}

class PromoCardModel extends PromoCard {
  const PromoCardModel({
    required super.id,
    required super.label,
    required super.title,
    required super.image,
  });

  /// topCollections si newCollection folosesc cheia "label".
  factory PromoCardModel.fromJson(Map<String, dynamic> json) => PromoCardModel(
    id: (json['id'] ?? 'new-collection') as String,
    label: json['label'] as String,
    title: json['title'] as String,
    image: json['imageUrl'] as String,
  );

  /// categoryPromos folosesc cheia "category" in loc de "label".
  factory PromoCardModel.fromCategoryJson(Map<String, dynamic> json) =>
      PromoCardModel(
        id: json['id'] as String,
        label: json['category'] as String,
        title: json['title'] as String,
        image: json['imageUrl'] as String,
      );
}

class StoreFeedModel extends StoreFeed {
  const StoreFeedModel({
    required super.storeName,
    required super.categories,
    required super.hero,
    required super.featured,
    required super.newCollection,
    required super.recommended,
    required super.topCollections,
    required super.categoryPromos,
  });

  factory StoreFeedModel.fromJson(Map<String, dynamic> json) => StoreFeedModel(
    storeName: json['storeName'] as String,
    categories: _list(json['categories'], CategoryModel.fromJson),
    hero: HeroBannerModel.fromJson(json['heroBanner'] as Map<String, dynamic>),
    featured: _list(json['featureProducts'], ProductModel.fromJson),
    newCollection:
    PromoCardModel.fromJson(json['newCollection'] as Map<String, dynamic>),
    recommended: _list(json['recommended'], ProductModel.fromJson),
    topCollections: _list(json['topCollections'], PromoCardModel.fromJson),
    categoryPromos:
    _list(json['categoryPromos'], PromoCardModel.fromCategoryJson),
  );
}