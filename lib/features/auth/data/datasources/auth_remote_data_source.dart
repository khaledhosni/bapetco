import 'package:dio/dio.dart';
import 'package:badr_final_project/features/auth/data/models/login_request_model.dart';
import 'package:badr_final_project/features/auth/data/models/login_response_model.dart';
import 'package:badr_final_project/features/auth/data/models/register_request_model.dart';
import 'package:badr_final_project/features/auth/data/models/register_response_model.dart';

abstract class AuthRemoteDataSource {
  Future<LoginResponseModel> login(LoginRequestModel loginRequestModel);
  Future<RegisterResponseModel> register(
      RegisterRequestModel registerRequestModel);
}

class AuthRemoteDataSourceImpl implements AuthRemoteDataSource {
  final Dio dio;

  AuthRemoteDataSourceImpl({required this.dio});

  @override
  Future<LoginResponseModel> login(LoginRequestModel loginRequestModel) async {
    try {
      final response = await dio.post(
        'https://10.185.11.196:7017/api/auth/login',
        data: loginRequestModel.toJson(),
      );

      print(response.data);
      return LoginResponseModel.fromJson(response.data);
    } catch (e) {
      throw Exception('Failed to login'+ e.toString());
    }
  }

  @override
  Future<RegisterResponseModel> register(
      RegisterRequestModel registerRequestModel) async {
    try {
      final response = await dio.post(
        'https://10.185.11.196:7017/api/auth/register',
        data: registerRequestModel.toJson(),
      );
      return RegisterResponseModel.fromJson(response.data);
    } catch (e) {
      throw Exception('Failed to register');
    }
  }
}
