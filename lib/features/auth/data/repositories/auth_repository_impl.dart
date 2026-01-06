import 'package:badr_final_project/features/auth/data/datasources/auth_remote_data_source.dart';
import 'package:badr_final_project/features/auth/data/models/login_request_model.dart';
import 'package:badr_final_project/features/auth/data/models/login_response_model.dart';
import 'package:badr_final_project/features/auth/data/models/register_request_model.dart';
import 'package:badr_final_project/features/auth/data/models/register_response_model.dart';
import 'package:badr_final_project/features/auth/domain/repositories/auth_repository.dart';

class AuthRepositoryImpl implements AuthRepository {
  final AuthRemoteDataSource remoteDataSource;

  AuthRepositoryImpl({required this.remoteDataSource});

  @override
  Future<LoginResponseModel> login(LoginRequestModel loginRequestModel) async {
    return await remoteDataSource.login(loginRequestModel);
  }

  @override
  Future<RegisterResponseModel> register(
      RegisterRequestModel registerRequestModel) async {
    return await remoteDataSource.register(registerRequestModel);
  }
}
