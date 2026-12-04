import '../../core/error/exceptions.dart';
import '../../core/error/failures.dart';
import '../../core/result.dart';
import '../../domain/entities/entities.dart';
import '../../domain/repositories/store_repository.dart';
import '../datasources/store_remote_data_source.dart';

class StoreRepositoryImpl implements StoreRepository {
  StoreRepositoryImpl(this._remote);
  final StoreRemoteDataSource _remote;

  /// Transforma exceptiile (Data) in Failure (domain), ca sa nu "scape" mai sus.
  Future<Result<T>> _guard<T>(Future<T> Function() action) async {
    try {
      return Ok(await action());
    } on ServerException catch (e) {
      return Err(ServerFailure(
          'Server error (${e.statusCode}). Please try again later.'));
    } on NetworkException catch (e) {
      return Err(NetworkFailure(e.message));
    } on ParsingException catch (e) {
      return Err(ParsingFailure(e.message));
    } catch (_) {
      // TypeError / cast gresit in fromJson
      return Err(const ParsingFailure(
          'Unexpected data format received from the server.'));
    }
  }

  @override
  Future<Result<StoreFeed>> getFeed() =>
      _guard<StoreFeed>(() => _remote.fetchFeed());

  @override
  Future<Result<ProductDetails>> getProductDetails(Product summary) {
    return _guard<ProductDetails>(() async {
      final details = await _remote.fetchProductDetails();

      // API-ul de test intoarce detalii doar pentru p003.
      if (details.product.id == summary.id) return details;

      // Pentru celelalte produse: datele de baza din feed + produse similare.
      return ProductDetails(
        product: summary,
        similar: details.similar.where((p) => p.id != summary.id).toList(),
        isFavorite: false,
      );
    });
  }
}