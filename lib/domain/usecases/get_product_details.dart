import '../../core/result.dart';
import '../entities/entities.dart';
import '../repositories/store_repository.dart';

class GetProductDetails {
  final StoreRepository _repository;
  const GetProductDetails(this._repository);

  Future<Result<ProductDetails>> call(Product summary) =>
      _repository.getProductDetails(summary);
}