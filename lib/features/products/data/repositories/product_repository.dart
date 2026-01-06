import 'package:badr_final_project/shared/network/api_client.dart';
import 'package:badr_final_project/shared/network/api_endpoints.dart';


import '../models/product_model.dart';

/// Encapsulates data fetching and persistence logic for products.
class ProductRepository {
  final ApiClient _apiClient;

  ProductRepository(this._apiClient);

  /// Returns all products from the API.
  Future<List<Product>> getProducts() async {
    final response =
        await _apiClient.get<List<dynamic>>(ApiEndpoints.products);
    final list = response.data ?? [];
    return list.map((e) => Product.fromJson(e as Map<String, dynamic>)).toList();
  }

  /// Returns a single product by [id].
  Future<Product> getProduct(String id) async {
    final response = await _apiClient.get<Map<String, dynamic>>(
      '${ApiEndpoints.products}/$id',
    );
    final data = response.data ?? <String, dynamic>{};
    return Product.fromJson(data);
  }

  /// Creates a new product.
  Future<Product> addProduct({
    required String name,
    required num price,
    required String description,
    required int rating,
    required String category,
    required bool available,
    required String quantity,
    required String photo,
  }) async {
    final response =
        await _apiClient.post<Map<String, dynamic>>(ApiEndpoints.products, data: {
      'name': name,
      'price': price,
      'description': description,
      'rating': rating,
      'category': category,
      'available': available,
      'quantity': quantity,
      'photo': photo,
    });
    final data = response.data ?? {};
    return Product.fromJson(data);
  }

  /// Updates an existing product.
  Future<Product> editProduct(
    String id, {
    required String name,
    required num price,
    required String description,
    required int rating,
    required String category,
    required bool available,
    required String quantity,
    required String photo,
  }) async {
    final response = await _apiClient.put<Map<String, dynamic>>(
      '${ApiEndpoints.products}/$id',
      data: {
        'name': name,
        'price': price,
        'description': description,
        'rating': rating,
        'category': category,
        'available': available,
        'quantity': quantity,
        'photo': photo,
      },
    );
    final data = response.data ?? {};
    return Product.fromJson(data);
  }

  /// Deletes a product by [id].
  Future<void> deleteProduct(String id) async {
    await _apiClient.delete('${ApiEndpoints.products}/$id');
  }
}