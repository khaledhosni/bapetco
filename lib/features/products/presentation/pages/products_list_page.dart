import 'package:badr_final_project/features/products/presentation/vm/products_vm.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart' hide Trans;
import 'package:easy_localization/easy_localization.dart';

import '../../../../shared/routes/app_routes.dart';
import '../../../../shared/ui/widgets/loading_view.dart';
import '../../../../shared/ui/widgets/error_view.dart';

/// Displays a list of products with ability to refresh, add, edit, delete.
class ProductsListPage extends GetView<ProductsVM> {
  const ProductsListPage({super.key});

  @override
  Widget build(BuildContext context) {

    return Scaffold(
      appBar: AppBar(
        title: Text('products'.tr()),
        actions: [
          IconButton(
            icon: const Icon(Icons.refresh),
            onPressed: controller.loadProducts,
          ),
        ],
      ),
      floatingActionButton: FloatingActionButton(
        onPressed: () => Get.toNamed(AppRoutes.productCreate),
        child: const Icon(Icons.add),
      ),
      body: Obx(() {
        if (controller.isLoading.value) {
          return LoadingView(message: 'loading'.tr());
        }
        if (controller.error.value != null) {
          return ErrorView(
            message: controller.error.value!,
            onRetry: controller.loadProducts,
          );
        }
        if (controller.products.isEmpty) {
          return Center(child: Text('no_products'.tr()));
        }
        return ListView.separated(
          itemCount: controller.products.length,
          separatorBuilder: (_, __) => const Divider(height: 1),
          itemBuilder: (context, index) {
            final product = controller.products[index];
            return ListTile(
              leading: CircleAvatar(
                backgroundImage: NetworkImage(product.photo),
              ),
              title: Text(product.name),
              subtitle: Text('${'price'.tr()}: ${product.price}'),
              onTap: () {
                Get.toNamed(AppRoutes.productDetails, arguments: product.id);
              },
              trailing: IconButton(
                icon: const Icon(Icons.delete_outline),
                onPressed: () async {
                  final bool? ok = await Get.dialog<bool>(
                    AlertDialog(
                      title: Text('delete'.tr()),
                      content: Text('confirm_delete'.tr()),
                      actions: [
                        TextButton(
                          onPressed: () => Get.back(result: false),
                          child: Text('cancel'.tr()),
                        ),
                        TextButton(
                          onPressed: () => Get.back(result: true),
                          child: Text('ok'.tr()),
                        ),
                      ],
                    ),
                  );
                  if (ok == true) {
                    controller.deleteProduct(product.id);
                  }
                },
              ),
            );
          },
        );
      }),
    );
  }
}