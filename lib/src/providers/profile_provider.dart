import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../controllers/profile_controller.dart';
import '../models/user_model.dart';

final profileControllerProvider =
    StateNotifierProvider<ProfileController, UserModel?>((ref) {
  return ProfileController();
});
