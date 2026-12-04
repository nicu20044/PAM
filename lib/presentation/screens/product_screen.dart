import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../../domain/entities/entities.dart';
import '../../domain/usecases/get_product_details.dart';
import '../cubits/favorites_cubit.dart';
import '../cubits/product_details_cubit.dart';
import '../widgets/status_views.dart';
import 'product_detail_view.dart';

class ProductScreen extends StatelessWidget {
  final Product product; // produsul "scurt", din lista pe care s-a apasat
  const ProductScreen({super.key, required this.product});

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (ctx) =>
      ProductDetailsCubit(ctx.read<GetProductDetails>(), product)..load(),
      child: BlocConsumer<ProductDetailsCubit, ProductDetailsState>(
        listenWhen: (prev, curr) =>
        prev.status != DetailsStatus.success &&
            curr.status == DetailsStatus.success,
        listener: (ctx, state) {
          final d = state.details!;
          ctx.read<FavoritesCubit>().seedOnce(d.product.id, d.isFavorite);
        },
        builder: (ctx, state) => switch (state.status) {
          DetailsStatus.loading => Scaffold(
            appBar: AppBar(),
            body: const LoadingView(),
          ),
          DetailsStatus.error => Scaffold(
            appBar: AppBar(),
            body: ErrorView(
              message: state.error ?? 'Unknown error',
              onRetry: () => ctx.read<ProductDetailsCubit>().load(),
            ),
          ),
          DetailsStatus.success => ProductDetailView(
            product: state.details!.product,
            similar: state.details!.similar,
          ),
        },
      ),
    );
  }
}