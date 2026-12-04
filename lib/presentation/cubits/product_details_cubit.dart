import 'package:flutter_bloc/flutter_bloc.dart';

import '../../core/result.dart';
import '../../domain/entities/entities.dart';
import '../../domain/usecases/get_product_details.dart';

enum DetailsStatus { loading, success, error }

class ProductDetailsState {
  final DetailsStatus status;
  final ProductDetails? details;
  final String? error;

  const ProductDetailsState({
    this.status = DetailsStatus.loading,
    this.details,
    this.error,
  });
}

class ProductDetailsCubit extends Cubit<ProductDetailsState> {
  ProductDetailsCubit(this._getDetails, this._summary)
      : super(const ProductDetailsState());

  final GetProductDetails _getDetails;
  final Product _summary;

  Future<void> load() async {
    emit(const ProductDetailsState()); // Loading

    final result = await _getDetails(_summary);
    if (isClosed) return; // utilizatorul a iesit din ecran intre timp

    switch (result) {
      case Ok<ProductDetails>(:final value):
        emit(ProductDetailsState(
            status: DetailsStatus.success, details: value));
      case Err<ProductDetails>(:final failure):
        emit(ProductDetailsState(
            status: DetailsStatus.error, error: failure.message));
    }
  }
}