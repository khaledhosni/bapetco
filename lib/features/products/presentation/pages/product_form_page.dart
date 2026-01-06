import 'package:badr_final_project/features/products/presentation/vm/product_form_vm.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart' hide Trans;
import 'package:easy_localization/easy_localization.dart';

import '../../../../shared/ui/widgets/app_text_field.dart';
import '../../../../shared/ui/widgets/primary_button.dart';
import '../../../../shared/utils/validators.dart';
import '../../data/models/product_model.dart';

/// Page for creating or editing a product.
class ProductFormPage extends GetView<ProductFormVM> {
  const ProductFormPage({super.key});

  @override
  Widget build(BuildContext context) {
    final Product? editingProduct = Get.arguments as Product?;
    if (editingProduct != null) {
      controller.initForEdit(editingProduct);
    }

    return Scaffold(
      appBar: AppBar(
        title: Text(editingProduct == null
            ? 'add_product'.tr()
            : 'edit_product'.tr()),
      ),
      body: Form(
        key: controller.formKey,
        child: ListView(
          padding: const EdgeInsets.all(16),
          children: [
            AppTextField(
              controller: controller.nameCtrl,
              label: 'name'.tr(),
              validator: (v) => Validators.required(v, 'name'.tr() + ' is required'),
            ),
            const SizedBox(height: 12),
            AppTextField(
              controller: controller.priceCtrl,
              label: 'price'.tr(),
              keyboardType: TextInputType.number,
              validator: (v) => Validators.numeric(v, 'price'.tr() + ' is invalid'),
            ),
            const SizedBox(height: 12),
            AppTextField(
              controller: controller.descriptionCtrl,
              label: 'description'.tr(),
              validator: (v) => Validators.required(v, 'description'.tr() + ' is required'),
            ),
            const SizedBox(height: 12),
            AppTextField(
              controller: controller.ratingCtrl,
              label: 'rating'.tr(),
              keyboardType: TextInputType.number,
              validator: (v) => Validators.integer(v, 'rating'.tr() + ' is invalid'),
            ),
            const SizedBox(height: 12),
            AppTextField(
              controller: controller.categoryCtrl,
              label: 'category'.tr(),
              validator: (v) =>
                  Validators.required(v, 'category'.tr() + ' is required'),
            ),
            const SizedBox(height: 12),
            Row(
              children: [
                Text('available'.tr()),
                const Spacer(),
                Obx(() => Switch(
                      value: controller.available.value,
                      onChanged: (v) => controller.available.value = v,
                    )),
              ],
            ),
            const SizedBox(height: 12),
            AppTextField(
              controller: controller.quantityCtrl,
              label: 'quantity'.tr(),
              validator: (v) =>
                  Validators.required(v, 'quantity'.tr() + ' is required'),
            ),
            const SizedBox(height: 12),
            AppTextField(
              controller: controller.photoCtrl,
              label: 'photo'.tr(),
              validator: (v) => Validators.required(v, 'photo'.tr() + ' is required'),
            ),
            const SizedBox(height: 20),
            Obx(() => PrimaryButton(
                  onPressed: () async {
                    final Product? saved = await controller.save();
                    if (saved != null) {
                      // Return the created/updated product to the previous page.
                      Get.back(result: saved);
                      // Reset form for next use.
                      controller.editingProduct = null;
                    }
                  },
                  loading: controller.isSaving.value,
                  label: 'save'.tr(),
                )),
          ],
        ),
      ),
    );
  }
}