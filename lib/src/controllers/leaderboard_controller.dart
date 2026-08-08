import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../models/leaderboard_model.dart';
import '../repositories/leaderboard_repository.dart';

class LeaderboardController extends StateNotifier<AsyncValue<List<LeaderboardEntryModel>>> {
  final LeaderboardRepository _repository;

  LeaderboardController(this._repository) : super(const AsyncValue.loading()) {
    loadLeaderboard();
  }

  Future<void> loadLeaderboard() async {
    state = const AsyncValue.loading();
    try {
      final entries = await _repository.getLeaderboard();
      state = AsyncValue.data(entries);
    } catch (e, st) {
      state = AsyncValue.error(e, st);
    }
  }
}
