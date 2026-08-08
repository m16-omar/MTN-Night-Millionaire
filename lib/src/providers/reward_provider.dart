import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../controllers/reward_controller.dart';
import '../models/reward_model.dart';
import '../repositories/reward_repository.dart';
import '../services/reward_service.dart';
import 'auth_provider.dart';

final rewardServiceProvider = Provider<RewardService>((ref) {
  return RewardService(ref.watch(apiServiceProvider));
});

final rewardRepositoryProvider = Provider<RewardRepository>((ref) {
  return RewardRepository(ref.watch(rewardServiceProvider));
});

final rewardControllerProvider =
    StateNotifierProvider<RewardController, AsyncValue<List<RewardModel>>>((ref) {
  return RewardController(ref.watch(rewardRepositoryProvider));
});
