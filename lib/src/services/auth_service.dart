import '../models/user_model.dart';
import 'api_service.dart';

class AuthService {
  final ApiService _apiService;

  AuthService(this._apiService);

  ApiService get apiService => _apiService;

  Future<UserModel> login(String phoneNumber, String password) async {
    // Mock response / Django REST call
    return UserModel(
      id: 'usr_123',
      phoneNumber: phoneNumber,
      fullName: 'Millionaire Player',
      avatarUrl: '',
      walletBalance: 25000.0,
    );
  }

  Future<UserModel> register(String phoneNumber, String fullName, String password) async {
    return UserModel(
      id: 'usr_${DateTime.now().millisecondsSinceEpoch}',
      phoneNumber: phoneNumber,
      fullName: fullName,
      avatarUrl: '',
      walletBalance: 0.0,
    );
  }
}
