import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../models/reward_model.dart';
import '../repositories/reward_repository.dart';

class RewardController extends StateNotifier<AsyncValue<List<RewardModel>>> {
  final RewardRepository _repository;

  RewardController(this._repository) : super(const AsyncValue.loading()) {
    loadRewards();
  }

  Future<void> loadRewards() async {
    state = const AsyncValue.loading();
    try {
      final rewards = await _repository.getRewards();
      state = AsyncValue.data(rewards);
    } catch (e, st) {
      state = AsyncValue.error(e, st);
    }
  }
}
