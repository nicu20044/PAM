import 'package:flutter_bloc/flutter_bloc.dart';

import '../../core/result.dart';
import '../../domain/entities/entities.dart';
import '../../domain/usecases/get_feed.dart';

enum CatalogStatus { loading, success, error }

class CatalogState {
  final CatalogStatus status;
  final StoreFeed? data;
  final String category;
  final String? error;

  const CatalogState({
    this.status = CatalogStatus.loading,
    this.data,
    this.category = 'women',
    this.error,
  });

  CatalogState copyWith({String? category}) => CatalogState(
    status: status,
    data: data,
    category: category ?? this.category,
    error: error,
  );

  List<Product> get featuredForCategory => data == null
      ? const []
      : data!.featured.where((p) => p.category == category).toList();
}

class CatalogCubit extends Cubit<CatalogState> {
  CatalogCubit(this._getFeed) : super(const CatalogState());

  final GetFeed _getFeed;

  Future<void> load() async {
    emit(CatalogState(category: state.category)); // Loading

    final result = await _getFeed(); // apel catre domain (use case)

    switch (result) {
      case Ok<StoreFeed>(:final value):
        final cats = value.categories;
        final initial = cats.isEmpty
            ? 'women'
            : cats.firstWhere((c) => c.selected, orElse: () => cats.first).id;
        emit(CatalogState(
            status: CatalogStatus.success, data: value, category: initial));
      case Err<StoreFeed>(:final failure):
        emit(CatalogState(
            status: CatalogStatus.error,
            category: state.category,
            error: failure.message));
    }
  }

  void selectCategory(String id) {
    if (state.status == CatalogStatus.success) {
      emit(state.copyWith(category: id));
    }
  }
}