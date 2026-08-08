import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../models/game_model.dart';
import '../repositories/game_repository.dart';

class GameController extends StateNotifier<AsyncValue<List<GameModel>>> {
  final GameRepository _repository;

  GameController(this._repository) : super(const AsyncValue.loading()) {
    loadGames();
  }

  Future<void> loadGames() async {
    state = const AsyncValue.loading();
    try {
      final games = await _repository.getGames();
      state = AsyncValue.data(games);
    } catch (e, st) {
      state = AsyncValue.error(e, st);
    }
  }
}
