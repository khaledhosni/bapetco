import 'package:get/get.dart';

import '../../features/auth/presentation/binding/auth_binding.dart';
import '../../features/auth/presentation/pages/login_page.dart';
import '../../features/auth/presentation/pages/register_page.dart';
import '../../features/products/bindings/products_binding.dart';
import '../../features/products/presentation/pages/products_list_page.dart';
import '../../features/products/presentation/pages/product_form_page.dart';
import '../../features/products/presentation/pages/product_details_page.dart';
import 'app_routes.dart';

/// Defines all routes in the application and the bindings associated with them.
class AppPages {
  AppPages._();

  static final pages = [
    GetPage(
      name: AppRoutes.login,
      page: () => const LoginPage(),
      binding: AuthBinding(),
    ),
    GetPage(
      name: AppRoutes.register,
      page: () => const RegisterPage(),
      binding: AuthBinding(),
    ),
    GetPage(
      name: AppRoutes.products,
      page: () => const ProductsListPage(),
      binding: ProductsBinding(),
    ),
    GetPage(
      name: AppRoutes.productCreate,
      page: () => const ProductFormPage(),
      bindings: [
        ProductsBinding(),
      ],
    ),
    GetPage(
      name: AppRoutes.productDetails,
      page: () => const ProductDetailsPage(),
      bindings: [
        ProductsBinding(),
      ],
    ),
    GetPage(
      name: AppRoutes.productEdit,
      page: () => const ProductFormPage(),
      bindings: [
        ProductsBinding(),
      ],
    ),
  ];
}
