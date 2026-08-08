import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../models/user_model.dart';

class ProfileController extends StateNotifier<UserModel?> {
  ProfileController()
      : super(
          UserModel(
            id: 'usr_001',
            phoneNumber: '+2348000000000',
            fullName: 'Millionaire Player',
            avatarUrl: '',
            walletBalance: 150000.0,
          ),
        );

  void updateProfile({String? fullName, String? avatarUrl}) {
    if (state != null) {
      state = UserModel(
        id: state!.id,
        phoneNumber: state!.phoneNumber,
        fullName: fullName ?? state!.fullName,
        avatarUrl: avatarUrl ?? state!.avatarUrl,
        walletBalance: state!.walletBalance,
      );
    }
  }
}
