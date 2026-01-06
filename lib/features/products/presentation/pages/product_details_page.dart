import 'package:badr_final_project/features/products/presentation/vm/product_details_vm.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart' hide Trans;
import 'package:easy_localization/easy_localization.dart';

import '../../../../shared/ui/widgets/loading_view.dart';
import '../../../../shared/ui/widgets/error_view.dart';

/// Displays details of a single product.
class ProductDetailsPage extends GetView<ProductDetailsVM> {
  const ProductDetailsPage({super.key});

  @override
  Widget build(BuildContext context) {
    final String id = Get.arguments as String;

    // Load the product data when this page is created.
    controller.load(id);

    return Scaffold(
      appBar: AppBar(title: Text('product_details'.tr())),
      body: Obx(() {
        if (controller.isLoading.value) {
          return LoadingView(message: 'loading'.tr());
        }
        if (controller.error.value != null) {
          return ErrorView(
            message: controller.error.value!,
            onRetry: () => controller.load(id),
          );
        }
        final product = controller.product.value;
        if (product == null) {
          return Center(child: Text('Product not found'));
        }
        return SingleChildScrollView(
          padding: const EdgeInsets.all(16),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Center(
                child: Image.network(
                  product.photo,
                  width: 200,
                  height: 200,
                  fit: BoxFit.cover,
                  errorBuilder: (context, error, stackTrace) =>
                      const Icon(Icons.image_not_supported, size: 100),
                ),
              ),
              const SizedBox(height: 20),
              Text(
                product.name,
                style: Theme.of(context).textTheme.headlineSmall,
              ),
              const SizedBox(height: 8),
              Text('${'price'.tr()}: ${product.price}'),
              const SizedBox(height: 4),
              Text('${'rating'.tr()}: ${product.rating}'),
              const SizedBox(height: 4),
              Text('${'category'.tr()}: ${product.category}'),
              const SizedBox(height: 4),
              Text('${'available'.tr()}: ${product.available ? 'Yes' : 'No'}'),
              const SizedBox(height: 4),
              Text('${'quantity'.tr()}: ${product.quantity}'),
              const SizedBox(height: 12),
              Text('description'.tr() + ':'),
              Text(product.description),
            ],
          ),
        );
      }),
    );
  }
}