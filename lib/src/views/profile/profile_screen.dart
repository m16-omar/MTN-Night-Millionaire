import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import '../../../const/app_colors.dart';
import '../../providers/profile_provider.dart';

class ProfileScreen extends ConsumerWidget {
  const ProfileScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final user = ref.watch(profileControllerProvider);

    return Scaffold(
      backgroundColor: AppColors.background,
      appBar: AppBar(
        backgroundColor: AppColors.background,
        title: const Text('My Profile', style: TextStyle(fontWeight: FontWeight.bold, color: AppColors.textPrimary)),
      ),
      body: Padding(
        padding: const EdgeInsets.all(24.0),
        child: Column(
          children: [
            const CircleAvatar(
              radius: 48,
              backgroundColor: AppColors.cardBackground,
              child: Icon(Icons.person, size: 54, color: AppColors.accentGold),
            ),
            const SizedBox(height: 16),
            Text(
              user?.fullName ?? 'Millionaire Player',
              style: const TextStyle(fontSize: 22, fontWeight: FontWeight.bold, color: AppColors.textPrimary),
            ),
            const SizedBox(height: 4),
            Text(
              user?.phoneNumber ?? '+2348000000000',
              style: const TextStyle(fontSize: 14, color: AppColors.textSecondary),
            ),
            const SizedBox(height: 32),
            ListTile(
              leading: const Icon(Icons.edit_rounded, color: AppColors.accentGold),
              title: const Text('Edit Profile', style: TextStyle(color: AppColors.textPrimary)),
              trailing: const Icon(Icons.chevron_right_rounded, color: AppColors.textMuted),
              onTap: () => context.push('/edit-profile'),
            ),
            const Divider(color: AppColors.cardBorder),
            ListTile(
              leading: const Icon(Icons.settings_rounded, color: AppColors.accentGold),
              title: const Text('Settings', style: TextStyle(color: AppColors.textPrimary)),
              trailing: const Icon(Icons.chevron_right_rounded, color: AppColors.textMuted),
              onTap: () => context.push('/settings'),
            ),
            const Divider(color: AppColors.cardBorder),
            ListTile(
              leading: const Icon(Icons.logout_rounded, color: AppColors.error),
              title: const Text('Logout', style: TextStyle(color: AppColors.error)),
              onTap: () => context.go('/login'),
            ),
          ],
        ),
      ),
    );
  }
}
