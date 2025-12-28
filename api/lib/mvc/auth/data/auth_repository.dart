import '../../../core/dio_client.dart';
import 'user_model.dart';

class AuthRepository {
  final DioClient client;

  AuthRepository(this.client);

  Future<Map<String, dynamic>> register({
    required String name,
    required String email,
    required String password,
    required String passwordConfirmation,
  }) async {
    final response = await client.post(
      '/register',
      data: {
        'name': name,
        'email': email,
        'password': password,
        'password_confirmation': passwordConfirmation,
      },
    );

    return {
      'message': response.data['message'] ?? 'Registration successful',
    };
  }

  Future<Map<String, dynamic>> login({
    required String email,
    required String password,
  }) async {
    final response = await client.post(
      '/login',
      data: {
        'email': email,
        'password': password,
      },
    );

    return {
      'user': UserModel.fromJson(response.data['user']),
      'token': response.data['token'],
      'message': response.data['message'],
    };
  }

  Future<void> logout() async {
    await client.post('/logout');
  }
}
