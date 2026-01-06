import 'package:get/get.dart';

import '../../data/models/product_model.dart';
import '../../data/repositories/product_repository.dart';

/// View model responsible for loading a single product by id.
class ProductDetailsVM extends GetxController {
  final ProductRepository repository;
  ProductDetailsVM(this.repository);

  final isLoading = false.obs;
  final error = RxnString();
  final product = Rxn<Product>();

  /// Loads a product by [id].
  Future<void> load(String id) async {
    try {
      isLoading.value = true;
      error.value = null;
      final result = await repository.getProduct(id);
      product.value = result;
    } catch (e) {
      error.value = e.toString();
    } finally {
      isLoading.value = false;
    }
  }
}