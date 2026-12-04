import '../../domain/entities/entities.dart';
import 'product_model.dart';

class ProductDetailsModel extends ProductDetails {
  const ProductDetailsModel({
    required super.product,
    required super.similar,
    required super.isFavorite,
  });

  factory ProductDetailsModel.fromJson(Map<String, dynamic> json) {
    final p = json['product'] as Map<String, dynamic>;
    return ProductDetailsModel(
      product: ProductModel.fromDetailsJson(p),
      similar: (p['similarProducts'] as List)
          .map((e) => ProductModel.fromJson(e as Map<String, dynamic>))
          .toList(),
      isFavorite: (p['actions']?['isFavorite'] ?? false) as bool,
    );
  }
}