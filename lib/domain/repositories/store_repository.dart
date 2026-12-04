import '../../core/result.dart';
import '../entities/entities.dart';

/// Contractul (interfata) pe care Data trebuie sa il respecte.
/// domain nu stie nimic despre HTTP sau JSON.
abstract class StoreRepository {
  Future<Result<StoreFeed>> getFeed();
  Future<Result<ProductDetails>> getProductDetails(Product summary);
}