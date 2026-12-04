import '../../core/result.dart';
import '../entities/entities.dart';
import '../repositories/store_repository.dart';

class GetFeed {
  final StoreRepository _repository;
  const GetFeed(this._repository);

  Future<Result<StoreFeed>> call() => _repository.getFeed();
}