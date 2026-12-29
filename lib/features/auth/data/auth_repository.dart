// Create Auth Repository


import 'package:dio/dio.dart';

import '../../../core/constants/api_constants.dart';
import '../../../core/network/api_client.dart';
import '../../../core/storage/token_storage.dart';
import 'login_model.dart';

class AuthRepository {
  final ApiClient _apiClient;
  final TokenStorage _tokenStorage;

  AuthRepository(this._apiClient, this._tokenStorage);

  Future<LoginModel> login({
    required String email,
    required String password,
  }) async {
    try {
      final response = await _apiClient.dio.post(
        ApiConstants.login,
        data: {
          'email': email,
          'password': password,
          'deviceName': 'Borno Student App',
        },
      );

      final loginModel = LoginModel.fromJson(response.data);

      await _tokenStorage.saveTokens(
        accessToken: loginModel.accessToken,
        refreshToken: loginModel.refreshToken,
      );

      return loginModel;
    } on DioException catch (e) {
      final responseData = e.response?.data;

      if (responseData is Map<String, dynamic>) {
        throw Exception(
          responseData['message']?.toString() ??
              'Login failed. Please try again.',
        );
      }

      if (e.response == null) {
        throw Exception(
          'Unable to connect to server. Check your internet connection.',
        );
      }

      throw Exception('Login failed. Please try again.');
    } catch (e) {
      rethrow;
    }
  }
}
