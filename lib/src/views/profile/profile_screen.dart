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
      body: SafeArea(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            _buildHeader(),
            Expanded(
              child: SingleChildScrollView(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    _buildProfileCard(user?.fullName),
                    const SizedBox(height: 16),
                    _buildStatsRow(),
                    const SizedBox(height: 12),
                    _buildRankBanner(),
                    const SizedBox(height: 20),
                    _buildSection('ACCOUNT', [
                      _SettingsItem(icon: Icons.person_outline_rounded, iconColor: AppColors.accentGold, title: 'Personal Information', subtitle: 'Update your personal details', onTap: () => context.push('/edit-profile')),
                      _SettingsItem(icon: Icons.lock_outline_rounded, iconColor: AppColors.success, title: 'Security', subtitle: 'Password, 2FA and login settings', onTap: () {}),
                      _SettingsItem(icon: Icons.notifications_none_rounded, iconColor: AppColors.purple, title: 'Notifications', subtitle: 'Manage your notifications', onTap: () {}),
                      _SettingsItem(icon: Icons.credit_card_rounded, iconColor: AppColors.info, title: 'Payment Methods', subtitle: 'Manage cards and payment options', onTap: () {}),
                    ]),
                    const SizedBox(height: 20),
                    _buildSection('ACTIVITY', null, activityGrid: true),
                    const SizedBox(height: 20),
                    _buildSection('SUPPORT', [
                      _SettingsItem(icon: Icons.help_outline_rounded, iconColor: AppColors.accentGold, title: 'Help Center', subtitle: 'Get help and support', onTap: () {}),
                      _SettingsItem(icon: Icons.chat_bubble_outline_rounded, iconColor: AppColors.success, title: 'Contact Us', subtitle: "We're here to help", onTap: () {}),
                      _SettingsItem(icon: Icons.shield_outlined, iconColor: AppColors.purple, title: 'Privacy Policy', subtitle: 'Read our privacy policy', onTap: () {}),
                      _SettingsItem(icon: Icons.description_outlined, iconColor: AppColors.info, title: 'Terms of Service', subtitle: 'Read our terms and conditions', onTap: () {}),
                    ]),
                    const SizedBox(height: 20),
                    _buildLogoutButton(context),
                    const SizedBox(height: 32),
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildHeader() {
    return Padding(
      padding: const EdgeInsets.fromLTRB(16, 12, 16, 0),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const Text('Profile', style: TextStyle(color: AppColors.textPrimary, fontSize: 26, fontWeight: FontWeight.w800)),
              Text('Manage your account and preferences', style: TextStyle(color: AppColors.textSecondary, fontSize: 12)),
            ],
          ),
          Row(
            children: [
              Container(
                width: 40,
                height: 40,
                decoration: BoxDecoration(color: AppColors.cardBackground, borderRadius: BorderRadius.circular(10), border: Border.all(color: AppColors.cardBorder)),
                child: const Icon(Icons.settings_outlined, color: AppColors.textPrimary, size: 22),
              ),
              const SizedBox(width: 8),
              Stack(
                children: [
                  Container(
                    width: 40,
                    height: 40,
                    decoration: BoxDecoration(color: AppColors.cardBackground, borderRadius: BorderRadius.circular(10), border: Border.all(color: AppColors.cardBorder)),
                    child: const Icon(Icons.notifications_outlined, color: AppColors.textPrimary, size: 22),
                  ),
                  Positioned(
                    top: 4, right: 4,
                    child: Container(
                      width: 14,
                      height: 14,
                      decoration: const BoxDecoration(color: AppColors.error, shape: BoxShape.circle),
                      child: const Center(child: Text('3', style: TextStyle(color: Colors.white, fontSize: 8, fontWeight: FontWeight.bold))),
                    ),
                  ),
                ],
              ),
            ],
          ),
        ],
      ),
    );
  }

  Widget _buildProfileCard(String? name) {
    return Padding(
      padding: const EdgeInsets.fromLTRB(16, 16, 16, 0),
      child: Container(
        padding: const EdgeInsets.all(16),
        decoration: BoxDecoration(
          color: AppColors.cardBackground,
          borderRadius: BorderRadius.circular(20),
          border: Border.all(color: AppColors.cardBorder),
        ),
        child: Row(
          children: [
            Stack(
              children: [
                Container(
                  width: 72,
                  height: 72,
                  decoration: BoxDecoration(
                    shape: BoxShape.circle,
                    color: AppColors.accentGoldMuted,
                    border: Border.all(color: AppColors.accentGold, width: 2),
                  ),
                  child: const Icon(Icons.person_rounded, color: AppColors.accentGold, size: 44),
                ),
                Positioned(
                  bottom: 0, right: 0,
                  child: Container(
                    width: 24,
                    height: 24,
                    decoration: BoxDecoration(
                      color: AppColors.cardBackground,
                      shape: BoxShape.circle,
                      border: Border.all(color: AppColors.cardBorder),
                    ),
                    child: const Icon(Icons.camera_alt_rounded, color: AppColors.textSecondary, size: 13),
                  ),
                ),
              ],
            ),
            const SizedBox(width: 14),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    children: [
                      Text(
                        name ?? 'Umar',
                        style: const TextStyle(color: AppColors.textPrimary, fontSize: 18, fontWeight: FontWeight.w800),
                      ),
                      const SizedBox(width: 6),
                      const Icon(Icons.edit_rounded, color: AppColors.textMuted, size: 16),
                    ],
                  ),
                  Row(
                    children: [
                      const Text('Level 12', style: TextStyle(color: AppColors.accentGold, fontSize: 13, fontWeight: FontWeight.w600)),
                      Text(' · Night Millionaire', style: TextStyle(color: AppColors.accentGold, fontSize: 13)),
                    ],
                  ),
                  const SizedBox(height: 3),
                  Text('umar@example.com', style: TextStyle(color: AppColors.textSecondary, fontSize: 12)),
                  const SizedBox(height: 4),
                  Container(
                    padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 3),
                    decoration: BoxDecoration(
                      color: AppColors.success.withValues(alpha: 0.1),
                      borderRadius: BorderRadius.circular(8),
                      border: Border.all(color: AppColors.success.withValues(alpha: 0.3)),
                    ),
                    child: const Row(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        Icon(Icons.check_circle_outline_rounded, color: AppColors.success, size: 12),
                        SizedBox(width: 4),
                        Text('Verified', style: TextStyle(color: AppColors.success, fontSize: 11, fontWeight: FontWeight.w600)),
                      ],
                    ),
                  ),
                ],
              ),
            ),
            // Badge
            Container(
              width: 70,
              height: 80,
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Container(
                    width: 52,
                    height: 52,
                    decoration: BoxDecoration(
                      color: AppColors.accentGoldMuted,
                      borderRadius: BorderRadius.circular(10),
                      border: Border.all(color: AppColors.accentGold, width: 2),
                    ),
                    child: const Icon(Icons.military_tech_rounded, color: AppColors.accentGold, size: 32),
                  ),
                  const SizedBox(height: 4),
                  const Text('Night', style: TextStyle(color: AppColors.textSecondary, fontSize: 9)),
                  const Text('Millionaire', style: TextStyle(color: AppColors.textSecondary, fontSize: 9)),
                  Text('Top 12% Players', style: TextStyle(color: AppColors.accentGold, fontSize: 9, fontWeight: FontWeight.bold), textAlign: TextAlign.center),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildStatsRow() {
    final stats = [
      (Icons.star_rounded, AppColors.accentGold, 'Total Points', '15,000 pts'),
      (Icons.emoji_events_rounded, AppColors.success, 'Games Played', '128 Games'),
      (Icons.gps_fixed_rounded, AppColors.info, 'Accuracy', '85%'),
      (Icons.local_fire_department_rounded, AppColors.error, 'Longest Streak', '7 Days'),
    ];

    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 16),
      child: Container(
        padding: const EdgeInsets.all(16),
        decoration: BoxDecoration(
          color: AppColors.cardBackground,
          borderRadius: BorderRadius.circular(16),
          border: Border.all(color: AppColors.cardBorder),
        ),
        child: Row(
          children: stats.map((s) {
            return Expanded(
              child: Column(
                children: [
                  Container(
                    width: 36,
                    height: 36,
                    decoration: BoxDecoration(
                      shape: BoxShape.circle,
                      color: s.$2.withValues(alpha: 0.12),
                    ),
                    child: Icon(s.$1, color: s.$2, size: 18),
                  ),
                  const SizedBox(height: 6),
                  Text(s.$3, style: TextStyle(color: AppColors.textMuted, fontSize: 10), textAlign: TextAlign.center),
                  const SizedBox(height: 2),
                  Text(
                    s.$4,
                    style: TextStyle(
                      color: s.$2,
                      fontSize: 11,
                      fontWeight: FontWeight.bold,
                    ),
                    textAlign: TextAlign.center,
                  ),
                ],
              ),
            );
          }).toList(),
        ),
      ),
    );
  }

  Widget _buildRankBanner() {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 16),
      child: Container(
        padding: const EdgeInsets.all(14),
        decoration: BoxDecoration(
          color: AppColors.accentGoldMuted,
          borderRadius: BorderRadius.circular(14),
          border: Border.all(color: AppColors.accentGold.withValues(alpha: 0.3)),
        ),
        child: Row(
          children: [
            const Icon(Icons.workspace_premium_rounded, color: AppColors.accentGold, size: 28),
            const SizedBox(width: 10),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const Text("You're in the Top 12%", style: TextStyle(color: AppColors.textPrimary, fontSize: 14, fontWeight: FontWeight.w700)),
                  Text('Keep playing to reach the top 10%', style: TextStyle(color: AppColors.textSecondary, fontSize: 12)),
                ],
              ),
            ),
            Container(
              padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
              decoration: BoxDecoration(
                color: AppColors.accentGold,
                borderRadius: BorderRadius.circular(10),
              ),
              child: const Row(
                children: [
                  Text('View Leaderboard', style: TextStyle(color: Colors.black, fontWeight: FontWeight.w700, fontSize: 12)),
                  SizedBox(width: 4),
                  Icon(Icons.arrow_forward_rounded, color: Colors.black, size: 14),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildSection(String title, List<_SettingsItem>? items, {bool activityGrid = false}) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Padding(
          padding: const EdgeInsets.fromLTRB(16, 0, 16, 10),
          child: Text(title, style: TextStyle(color: AppColors.textMuted, fontSize: 12, fontWeight: FontWeight.w700, letterSpacing: 1)),
        ),
        if (activityGrid) _buildActivityGrid(),
        if (items != null)
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 16),
            child: Container(
              decoration: BoxDecoration(
                color: AppColors.cardBackground,
                borderRadius: BorderRadius.circular(16),
                border: Border.all(color: AppColors.cardBorder),
              ),
              child: Column(
                children: items.asMap().entries.map((e) {
                  final i = e.key;
                  final item = e.value;
                  return Column(
                    children: [
                      ListTile(
                        contentPadding: const EdgeInsets.symmetric(horizontal: 16, vertical: 4),
                        leading: Container(
                          width: 38,
                          height: 38,
                          decoration: BoxDecoration(
                            color: item.iconColor.withValues(alpha: 0.1),
                            borderRadius: BorderRadius.circular(10),
                          ),
                          child: Icon(item.icon, color: item.iconColor, size: 20),
                        ),
                        title: Text(item.title, style: const TextStyle(color: AppColors.textPrimary, fontSize: 14, fontWeight: FontWeight.w600)),
                        subtitle: Text(item.subtitle, style: TextStyle(color: AppColors.textSecondary, fontSize: 12)),
                        trailing: const Icon(Icons.chevron_right_rounded, color: AppColors.textMuted),
                        onTap: item.onTap,
                      ),
                      if (i < items.length - 1) const Divider(height: 0, color: AppColors.divider, indent: 70),
                    ],
                  );
                }).toList(),
              ),
            ),
          ),
      ],
    );
  }

  Widget _buildActivityGrid() {
    final activities = [
      (Icons.history_rounded, AppColors.accentGold, 'Game History', 'View your past games'),
      (Icons.bar_chart_rounded, AppColors.success, 'Performance', 'Detailed statistics'),
      (Icons.emoji_events_rounded, AppColors.info, 'Achievements', 'Badges & milestones'),
      (Icons.people_outline_rounded, AppColors.purple, 'Referrals', 'Invite friends & earn'),
    ];

    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 16),
      child: GridView.count(
        crossAxisCount: 4,
        crossAxisSpacing: 10,
        mainAxisSpacing: 10,
        shrinkWrap: true,
        physics: const NeverScrollableScrollPhysics(),
        childAspectRatio: 0.8,
        children: activities.map((a) {
          return Container(
            padding: const EdgeInsets.all(10),
            decoration: BoxDecoration(
              color: AppColors.cardBackground,
              borderRadius: BorderRadius.circular(14),
              border: Border.all(color: AppColors.cardBorder),
            ),
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Container(
                  width: 34,
                  height: 34,
                  decoration: BoxDecoration(
                    color: a.$2.withValues(alpha: 0.12),
                    shape: BoxShape.circle,
                  ),
                  child: Icon(a.$1, color: a.$2, size: 18),
                ),
                const SizedBox(height: 5),
                Text(a.$3, style: const TextStyle(color: AppColors.textPrimary, fontSize: 9, fontWeight: FontWeight.w700), textAlign: TextAlign.center),
                const SizedBox(height: 2),
                Text(a.$4, style: TextStyle(color: AppColors.textMuted, fontSize: 8), textAlign: TextAlign.center),
              ],
            ),
          );
        }).toList(),
      ),
    );
  }

  Widget _buildLogoutButton(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 16),
      child: GestureDetector(
        onTap: () => context.go('/login'),
        child: Container(
          width: double.infinity,
          height: 52,
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(14),
            border: Border.all(color: AppColors.error.withValues(alpha: 0.5)),
            color: AppColors.error.withValues(alpha: 0.05),
          ),
          child: const Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Icon(Icons.logout_rounded, color: AppColors.error, size: 20),
              SizedBox(width: 8),
              Text('Log Out', style: TextStyle(color: AppColors.error, fontSize: 15, fontWeight: FontWeight.w700)),
            ],
          ),
        ),
      ),
    );
  }
}

class _SettingsItem {
  final IconData icon;
  final Color iconColor;
  final String title;
  final String subtitle;
  final VoidCallback? onTap;

  const _SettingsItem({
    required this.icon,
    required this.iconColor,
    required this.title,
    required this.subtitle,
    this.onTap,
  });
}
