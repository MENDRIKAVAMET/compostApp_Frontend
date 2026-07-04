import 'package:dio/dio.dart';
import '../constants/api.dart';
import '../models/auth_response.dart';
import '../models/utilisateur.dart';
import '../utils/dio_client.dart';
import '../utils/secure_storage.dart';

class AuthRepository {
  final Dio _dio = DioClient.dio;

  Future<AuthResponse> register({
    required String nom,
    required String prenom,
    required String email,
    required String password,
  }) async {
    final response = await _dio.post(
      ApiConstants.register,
      data: {
        'nom': nom,
        'prenom': prenom,
        'email': email,
        'password': password,
      },
    );
    return AuthResponse.fromJson(response.data);
  }

  Future<AuthResponse> login({
    required String email,
    required String password,
  }) async {
    final response = await _dio.post(
      ApiConstants.login,
      data: {
        'email': email,
        'password': password,
      },
    );
    return AuthResponse.fromJson(response.data);
  }

  Future<Utilisateur> getMe() async {
    final response = await _dio.get(ApiConstants.me);
    return Utilisateur.fromJson(response.data['data']);
  }

  Future<void> logout() async {
    await SecureStorage.clearTokens();
  }
}
