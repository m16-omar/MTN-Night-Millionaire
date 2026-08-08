import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../controllers/wallet_controller.dart';
import '../models/wallet_model.dart';
import '../repositories/wallet_repository.dart';
import '../services/wallet_service.dart';
import 'auth_provider.dart';

final walletServiceProvider = Provider<WalletService>((ref) {
  return WalletService(ref.watch(apiServiceProvider));
});

final walletRepositoryProvider = Provider<WalletRepository>((ref) {
  return WalletRepository(ref.watch(walletServiceProvider));
});

final walletControllerProvider =
    StateNotifierProvider<WalletController, AsyncValue<WalletModel>>((ref) {
  return WalletController(ref.watch(walletRepositoryProvider));
});
