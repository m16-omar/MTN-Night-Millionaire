import '../models/user_model.dart';
import '../services/auth_service.dart';

class AuthRepository {
  final AuthService _authService;

  AuthRepository(this._authService);

  Future<UserModel> login(String phone, String password) async {
    return await _authService.login(phone, password);
  }

  Future<UserModel> register(String phone, String name, String password) async {
    return await _authService.register(phone, name, password);
  }
}
