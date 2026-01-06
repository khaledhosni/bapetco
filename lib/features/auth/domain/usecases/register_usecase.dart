import 'package:badr_final_project/features/auth/data/models/register_request_model.dart';
import 'package:badr_final_project/features/auth/data/models/register_response_model.dart';
import 'package:badr_final_project/features/auth/domain/repositories/auth_repository.dart';

class RegisterUseCase {
  final AuthRepository repository;

  RegisterUseCase({required this.repository});

  Future<RegisterResponseModel> call(
      RegisterRequestModel registerRequestModel) async {
    return await repository.register(registerRequestModel);
  }
}
