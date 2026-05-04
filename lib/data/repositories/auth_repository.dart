import 'package:base_2d3d_kit/services/api_service.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

class AuthRepository {
  final ApiService _api;
  AuthRepository(this._api);

  Future<String> login(String email, String password) async {
    final response = await _api.post(
      '/login',
      data: {'email': email, 'password': password},
    );
    return response.data['token'];
  }
}

final authRepositoryProvider = Provider(
  (ref) => AuthRepository(ref.read(apiServiceProvider)),
);
