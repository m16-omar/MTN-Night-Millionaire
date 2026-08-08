import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../controllers/game_controller.dart';
import '../models/game_model.dart';
import '../repositories/game_repository.dart';
import '../services/game_service.dart';
import 'auth_provider.dart';

final gameServiceProvider = Provider<GameService>((ref) {
  return GameService(ref.watch(apiServiceProvider));
});

final gameRepositoryProvider = Provider<GameRepository>((ref) {
  return GameRepository(ref.watch(gameServiceProvider));
});

final gameControllerProvider =
    StateNotifierProvider<GameController, AsyncValue<List<GameModel>>>((ref) {
  return GameController(ref.watch(gameRepositoryProvider));
});
