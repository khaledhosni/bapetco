import 'package:badr_final_project/features/auth/data/datasources/auth_remote_data_source.dart';
import 'package:badr_final_project/features/auth/data/repositories/auth_repository_impl.dart';
import 'package:badr_final_project/features/auth/domain/repositories/auth_repository.dart';
import 'package:badr_final_project/features/auth/domain/usecases/login_usecase.dart';
import 'package:badr_final_project/features/auth/domain/usecases/register_usecase.dart';
import 'package:badr_final_project/features/auth/presentation/controller/auth_controller.dart';
import 'package:badr_final_project/shared/network/dio_client.dart';
import 'package:badr_final_project/shared/network/session_manager.dart';
import 'package:dio/dio.dart';
import 'package:get/get.dart';

class AuthBinding extends Bindings {
  @override
  void dependencies() {
    Get.lazyPut<AuthController>(() => AuthController(
        loginUseCase: Get.find(),
        registerUseCase: Get.find(),
        sessionManager: Get.find()));
    Get.lazyPut<LoginUseCase>(
        () => LoginUseCase(repository: Get.find<AuthRepository>()));
    Get.lazyPut<RegisterUseCase>(
        () => RegisterUseCase(repository: Get.find<AuthRepository>()));
    Get.lazyPut<AuthRepository>(
        () => AuthRepositoryImpl(remoteDataSource: Get.find()));
    Get.lazyPut<AuthRemoteDataSource>(
        () => AuthRemoteDataSourceImpl(dio: Get.find()));
    Get.lazyPut<Dio>(() => getDioClient());
    Get.lazyPut<SessionManager>(() => SessionManager());
  }
}
