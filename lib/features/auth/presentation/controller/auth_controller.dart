import 'package:badr_final_project/features/auth/data/models/login_request_model.dart';
import 'package:badr_final_project/features/auth/data/models/register_request_model.dart';
import 'package:badr_final_project/features/auth/domain/usecases/login_usecase.dart';
import 'package:badr_final_project/features/auth/domain/usecases/register_usecase.dart';
import 'package:badr_final_project/shared/network/session_manager.dart';
import 'package:badr_final_project/shared/routes/app_routes.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

class AuthController extends GetxController {
  final LoginUseCase loginUseCase;
  final RegisterUseCase registerUseCase;
  final SessionManager sessionManager;

  AuthController(
      {required this.loginUseCase, required this.registerUseCase, required this.sessionManager});

  // Login
  final TextEditingController loginEmailController = TextEditingController();
  final TextEditingController loginPasswordController = TextEditingController();
  final RxBool isLoginLoading = false.obs;

  // Register
  final TextEditingController registerFullNameController =
      TextEditingController();
  final TextEditingController registerEmailController = TextEditingController();
  final TextEditingController registerPhoneController = TextEditingController();
  final TextEditingController registerPasswordController =
      TextEditingController();
  final RxBool isRegisterLoading = false.obs;

  Future<void> login() async {
    isLoginLoading.value = true;
    try {
      final loginRequest = LoginRequestModel(
        login: loginEmailController.text,
        password: loginPasswordController.text,
        fcmToken: 'string', // Replace with actual FCM token
      );
      final loginResponse = await loginUseCase(loginRequest);
      await sessionManager.saveToken(loginResponse.accessToken);
      Get.offAllNamed(AppRoutes.products);
    } catch (e) {
      Get.snackbar('Error', 'Failed to login'+ e.toString());
    } finally {
      isLoginLoading.value = false;
    }
  }

  Future<void> register() async {
    isRegisterLoading.value = true;
    try {
      final registerRequest = RegisterRequestModel(
        fullName: registerFullNameController.text,
        email: registerEmailController.text,
        phone: registerPhoneController.text,
        password: registerPasswordController.text,
        fcmToken: 'string', // Replace with actual FCM token
      );
      final registerResponse = await registerUseCase(registerRequest);
      await sessionManager.saveToken(registerResponse.accessToken);
      Get.offAllNamed(AppRoutes.products);
    } catch (e) {
      Get.snackbar('Error', 'Failed to register');
    } finally {
      isRegisterLoading.value = false;
    }
  }
}
