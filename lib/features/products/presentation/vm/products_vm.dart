import 'package:get/get.dart';

import '../../data/models/product_model.dart';
import '../../data/repositories/product_repository.dart';

/// View model responsible for managing the list of products.
class ProductsVM extends GetxController {
  final ProductRepository repository;

  ProductsVM(this.repository);

  final isLoading = false.obs;
  final error = RxnString();
  final products = <Product>[].obs;

  @override
  void onInit() {
    super.onInit();
    loadProducts();
  }

  /// Loads all products from the repository.
  Future<void> loadProducts() async {
    try {
      isLoading.value = true;
      error.value = null;
      final result = await repository.getProducts();
      products.assignAll(result);
    } catch (e) {
      error.value = e.toString();
    } finally {
      isLoading.value = false;
    }
  }

  /// Deletes the product with the given [id].
  Future<void> deleteProduct(String id) async {
    try {
      await repository.deleteProduct(id);
      products.removeWhere((p) => p.id == id);
    } catch (e) {
      Get.snackbar('Error', e.toString());
    }
  }
}