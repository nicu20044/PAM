import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:http/http.dart' as http;

import 'data/datasources/store_remote_data_source.dart';
import 'data/repositories/store_repository_impl.dart';
import 'domain/usecases/get_feed.dart';
import 'domain/usecases/get_product_details.dart';
import 'presentation/cubits/cart_cubit.dart';
import 'presentation/cubits/catalog_cubit.dart';
import 'presentation/cubits/favorites_cubit.dart';
import 'presentation/screens/home_screen.dart';
import 'presentation/theme/app_theme.dart';

void main() {
  // Injectarea dependentelor (manual): Data -> Domain -> Presentation
  final repository =
  StoreRepositoryImpl(StoreRemoteDataSourceImpl(http.Client()));
  final getFeed = GetFeed(repository);
  final getProductDetails = GetProductDetails(repository);

  runApp(
    MultiRepositoryProvider(
      providers: [
        RepositoryProvider<GetProductDetails>.value(value: getProductDetails),
      ],
      child: MultiBlocProvider(
        providers: [
          BlocProvider(create: (_) => CatalogCubit(getFeed)..load()),
          BlocProvider(create: (_) => FavoritesCubit()),
          BlocProvider(create: (_) => CartCubit()),
        ],
        child: const GemStoreApp(),
      ),
    ),
  );
}

class GemStoreApp extends StatelessWidget {
  const GemStoreApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'GemStore',
      debugShowCheckedModeBanner: false,
      theme: buildTheme(),
      builder: (context, child) => ColoredBox(
        color: const Color(0xFFF1F1F3),
        child: Center(
          child: ConstrainedBox(
            constraints: const BoxConstraints(maxWidth: 430),
            child: ClipRect(child: child!),
          ),
        ),
      ),
      home: const HomeScreen(),
    );
  }
}