import 'package:flutter/material.dart';
import 'package:get/get.dart';

import '../../data/models/product_model.dart';
import '../../data/repositories/product_repository.dart';

/// View model used for creating or editing a product.
class ProductFormVM extends GetxController {
  final ProductRepository repository;
  ProductFormVM(this.repository);

  final formKey = GlobalKey<FormState>();

  final nameCtrl = TextEditingController();
  final priceCtrl = TextEditingController();
  final descriptionCtrl = TextEditingController();
  final ratingCtrl = TextEditingController();
  final categoryCtrl = TextEditingController();
  final available = false.obs;
  final quantityCtrl = TextEditingController();
  final photoCtrl = TextEditingController();

  final isSaving = false.obs;
  Product? editingProduct;

  /// Initializes fields with existing [product] values when editing.
  void initForEdit(Product product) {
    editingProduct = product;
    nameCtrl.text = product.name;
    priceCtrl.text = product.price.toString();
    descriptionCtrl.text = product.description;
    ratingCtrl.text = product.rating.toString();
    categoryCtrl.text = product.category;
    available.value = product.available;
    quantityCtrl.text = product.quantity;
    photoCtrl.text = product.photo;
  }

  /// Validates and saves the product. Returns the created or updated product.
  Future<Product?> save() async {
    if (!(formKey.currentState?.validate() ?? false)) return null;
    try {
      isSaving.value = true;
      final name = nameCtrl.text.trim();
      final price = num.tryParse(priceCtrl.text.trim()) ?? 0;
      final description = descriptionCtrl.text.trim();
      final rating = int.tryParse(ratingCtrl.text.trim()) ?? 0;
      final category = categoryCtrl.text.trim();
      final quantity = quantityCtrl.text.trim();
      final photo = photoCtrl.text.trim();
      final bool isAvailable = available.value;

      if (editingProduct == null) {
        return await repository.addProduct(
          name: name,
          price: price,
          description: description,
          rating: rating,
          category: category,
          available: isAvailable,
          quantity: quantity,
          photo: photo,
        );
      } else {
        return await repository.editProduct(
          editingProduct!.id,
          name: name,
          price: price,
          description: description,
          rating: rating,
          category: category,
          available: isAvailable,
          quantity: quantity,
          photo: photo,
        );
      }
    } finally {
      isSaving.value = false;
    }
  }

  @override
  void onClose() {
    nameCtrl.dispose();
    priceCtrl.dispose();
    descriptionCtrl.dispose();
    ratingCtrl.dispose();
    categoryCtrl.dispose();
    quantityCtrl.dispose();
    photoCtrl.dispose();
    super.onClose();
  }
}