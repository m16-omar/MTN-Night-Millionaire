import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import '../../../common/widgets/custom_button.dart';
import '../../../const/app_colors.dart';

class GameLobbyScreen extends StatelessWidget {
  final String gameId;

  const GameLobbyScreen({super.key, required this.gameId});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.background,
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.all(24.0),
          child: Column(
            children: [
              const Spacer(),
              const CircularProgressIndicator(color: AppColors.accentGold),
              const SizedBox(height: 32),
              const Text(
                'Waiting for Live Host...',
                style: TextStyle(fontSize: 24, fontWeight: FontWeight.bold, color: AppColors.textPrimary),
              ),
              const SizedBox(height: 8),
              const Text(
                'Game starts in 00:30 seconds. Get ready!',
                style: TextStyle(fontSize: 16, color: AppColors.textSecondary),
              ),
              const Spacer(),
              CustomButton(
                text: 'Start Live Game',
                onPressed: () => context.push('/live-game', extra: gameId),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
