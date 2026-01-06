import 'package:badr_final_project/features/auth/data/models/login_request_model.dart';
import 'package:badr_final_project/features/auth/data/models/login_response_model.dart';
import 'package:badr_final_project/features/auth/domain/repositories/auth_repository.dart';

class LoginUseCase {
  final AuthRepository repository;

  LoginUseCase({required this.repository});

  Future<LoginResponseModel> call(LoginRequestModel loginRequestModel) async {
    return await repository.login(loginRequestModel);
  }
}
