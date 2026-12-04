import 'dart:async';
import 'dart:convert';

import 'package:http/http.dart' as http;

import '../../core/constants/api_constants.dart';
import '../../core/error/exceptions.dart';
import '../models/feed_model.dart';
import '../models/product_details_model.dart';

abstract class StoreRemoteDataSource {
  Future<StoreFeedModel> fetchFeed();
  Future<ProductDetailsModel> fetchProductDetails();
}

/// Singurul loc din aplicatie care face cereri HTTP.
class StoreRemoteDataSourceImpl implements StoreRemoteDataSource {
  StoreRemoteDataSourceImpl(this._client);
  final http.Client _client;

  Future<Map<String, dynamic>> _getJson(String path) async {
    final uri = Uri.parse('${ApiConstants.baseUrl}$path');
    final http.Response response;

    try {
      response = await _client
          .get(uri, headers: const {'Accept': 'application/json'})
          .timeout(ApiConstants.timeout);
    } on TimeoutException {
      throw const NetworkException(
          'The server took too long to respond. Please try again.');
    } on http.ClientException {
      throw const NetworkException(
          'Could not reach the server. Check your internet connection.');
    }

    if (response.statusCode != 200) {
      throw ServerException(response.statusCode);
    }

    try {
      // utf8.decode pe bytes pastreaza corect diacriticele
      return jsonDecode(utf8.decode(response.bodyBytes)) as Map<String, dynamic>;
    } on FormatException {
      throw const ParsingException('Invalid JSON received from the server.');
    }
  }

  @override
  Future<StoreFeedModel> fetchFeed() async =>
      StoreFeedModel.fromJson(await _getJson(ApiConstants.feed));

  @override
  Future<ProductDetailsModel> fetchProductDetails() async =>
      ProductDetailsModel.fromJson(await _getJson(ApiConstants.feedDetails));
}