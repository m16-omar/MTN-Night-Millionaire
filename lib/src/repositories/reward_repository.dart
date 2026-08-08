import '../models/reward_model.dart';
import '../services/reward_service.dart';

class RewardRepository {
  final RewardService _rewardService;

  RewardRepository(this._rewardService);

  Future<List<RewardModel>> getRewards() async {
    return await _rewardService.getRewards();
  }
}
