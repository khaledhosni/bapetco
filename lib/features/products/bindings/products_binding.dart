import 'package:get/get.dart';

import '../../../shared/network/api_client.dart';
import '../data/repositories/product_repository.dart';
import '../presentation/vm/products_vm.dart';
import '../presentation/vm/product_form_vm.dart';
import '../presentation/vm/product_details_vm.dart';

/// Registers dependencies for the Products feature.
class ProductsBinding extends Bindings {
  @override
  void dependencies() {
    // A singleton ApiClient for this feature.
    Get.lazyPut<ApiClient>(() => ApiClient());
    // Repository depends on ApiClient.
    Get.lazyPut<ProductRepository>(() => ProductRepository(Get.find<ApiClient>()));

    // Main list view model.
    Get.lazyPut<ProductsVM>(() => ProductsVM(Get.find<ProductRepository>()));

    // Form view model. We lazily instantiate it when needed.
    Get.lazyPut<ProductFormVM>(() => ProductFormVM(Get.find<ProductRepository>()),
        fenix: true);

    // Details view model.
    Get.lazyPut<ProductDetailsVM>(() => ProductDetailsVM(Get.find<ProductRepository>()),
        fenix: true);
  }
}