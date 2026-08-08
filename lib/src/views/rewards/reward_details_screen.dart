import 'package:flutter/material.dart';
import '../../../const/app_colors.dart';

class RewardDetailsScreen extends StatelessWidget {
  final String rewardId;

  const RewardDetailsScreen({super.key, required this.rewardId});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.background,
      appBar: AppBar(
        backgroundColor: AppColors.background,
        title: const Text('Reward Details', style: TextStyle(color: AppColors.textPrimary)),
      ),
      body: const Padding(
        padding: EdgeInsets.all(24.0),
        child: Column(
          children: [
            Icon(Icons.emoji_events_rounded, size: 100, color: AppColors.accentGold),
            SizedBox(height: 24),
            Text(
              'Weekly Champion Bonus',
              style: TextStyle(fontSize: 24, fontWeight: FontWeight.bold, color: AppColors.textPrimary),
            ),
            SizedBox(height: 12),
            Text(
              'Congratulations on placing in the Top 3 of the Night Millionaire Showdown! Your ₦100,000 reward has been credited to your wallet.',
              textAlign: TextAlign.center,
              style: TextStyle(fontSize: 16, color: AppColors.textSecondary, height: 1.5),
            ),
          ],
        ),
      ),
    );
  }
}
