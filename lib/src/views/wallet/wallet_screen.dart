import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../../../const/app_colors.dart';
import '../../providers/wallet_provider.dart';

class WalletScreen extends ConsumerWidget {
  const WalletScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final walletState = ref.watch(walletControllerProvider);

    return Scaffold(
      backgroundColor: AppColors.background,
      body: SafeArea(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            _buildHeader(),
            Expanded(
              child: walletState.when(
                data: (wallet) => SingleChildScrollView(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      _buildBalanceCard(wallet.balance),
                      const SizedBox(height: 20),
                      _buildEarningsSummary(),
                      const SizedBox(height: 20),
                      _buildQuickActions(context),
                      const SizedBox(height: 20),
                      _buildRecentTransactions(),
                      const SizedBox(height: 16),
                      _buildInviteBanner(),
                      const SizedBox(height: 24),
                    ],
                  ),
                ),
                loading: () => const Center(child: CircularProgressIndicator(color: AppColors.accentGold)),
                error: (_, __) => const Center(child: Text('Error loading wallet', style: TextStyle(color: AppColors.error))),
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
              const Text(
                'Wallet',
                style: TextStyle(color: AppColors.textPrimary, fontSize: 26, fontWeight: FontWeight.w800),
              ),
              Text(
                'Manage your balance and withdrawals',
                style: TextStyle(color: AppColors.textSecondary, fontSize: 13),
              ),
            ],
          ),
          Stack(
            children: [
              const Icon(Icons.notifications_outlined, color: AppColors.textPrimary, size: 28),
              Positioned(
                top: 0, right: 0,
                child: Container(
                  width: 8, height: 8,
                  decoration: const BoxDecoration(color: AppColors.accentGold, shape: BoxShape.circle),
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }

  Widget _buildBalanceCard(double balance) {
    return Padding(
      padding: const EdgeInsets.fromLTRB(16, 16, 16, 0),
      child: Container(
        padding: const EdgeInsets.all(20),
        decoration: BoxDecoration(
          color: AppColors.cardBackground,
          borderRadius: BorderRadius.circular(20),
          border: Border.all(color: AppColors.accentGold.withValues(alpha: 0.25)),
          boxShadow: [
            BoxShadow(
              color: AppColors.accentGold.withValues(alpha: 0.05),
              blurRadius: 20,
              spreadRadius: 2,
            ),
          ],
        ),
        child: Column(
          children: [
            Row(
              children: [
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Row(
                        children: [
                          Text('Total Balance', style: TextStyle(color: AppColors.textSecondary, fontSize: 13)),
                          const SizedBox(width: 6),
                          const Icon(Icons.remove_red_eye_outlined, color: AppColors.textMuted, size: 16),
                        ],
                      ),
                      const SizedBox(height: 6),
                      Text(
                        '₦78,500.00',
                        style: const TextStyle(
                          color: AppColors.textPrimary,
                          fontSize: 32,
                          fontWeight: FontWeight.w900,
                        ),
                      ),
                      const SizedBox(height: 4),
                      Text('Available Balance', style: TextStyle(color: AppColors.textSecondary, fontSize: 12)),
                      const Text(
                        '₦68,500.00',
                        style: TextStyle(color: AppColors.textPrimary, fontSize: 16, fontWeight: FontWeight.w600),
                      ),
                    ],
                  ),
                ),
                // Wallet graphic
                Container(
                  width: 80,
                  height: 80,
                  decoration: BoxDecoration(
                    color: AppColors.accentGoldMuted,
                    borderRadius: BorderRadius.circular(16),
                  ),
                  child: const Icon(Icons.account_balance_wallet_rounded, color: AppColors.accentGold, size: 48),
                ),
              ],
            ),
            const SizedBox(height: 16),
            Row(
              children: [
                Expanded(
                  child: _ActionButton(
                    label: 'Withdraw',
                    icon: Icons.send_rounded,
                    isPrimary: true,
                    onTap: () {},
                  ),
                ),
                const SizedBox(width: 12),
                Expanded(
                  child: _ActionButton(
                    label: 'Top Up',
                    icon: Icons.add_circle_outline_rounded,
                    isPrimary: false,
                    onTap: () {},
                  ),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildEarningsSummary() {
    final items = [
      (Icons.swap_vert_rounded, AppColors.accentGold, 'Total Earnings', '₦128,500.00'),
      (Icons.emoji_events_rounded, AppColors.accentGold, 'Game Winnings', '₦98,000.00'),
      (Icons.card_giftcard_rounded, AppColors.purple, 'Bonus & Rewards', '₦22,500.00'),
      (Icons.group_outlined, AppColors.info, 'Referrals', '₦8,000.00'),
    ];

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Padding(
          padding: const EdgeInsets.fromLTRB(16, 0, 16, 10),
          child: Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              const Text('Earnings Summary', style: TextStyle(color: AppColors.textPrimary, fontSize: 16, fontWeight: FontWeight.w700)),
              Text('View History >', style: TextStyle(color: AppColors.accentGold, fontSize: 13)),
            ],
          ),
        ),
        Padding(
          padding: const EdgeInsets.symmetric(horizontal: 16),
          child: Container(
            padding: const EdgeInsets.all(16),
            decoration: BoxDecoration(
              color: AppColors.cardBackground,
              borderRadius: BorderRadius.circular(16),
              border: Border.all(color: AppColors.cardBorder),
            ),
            child: Row(
              children: items.map((item) {
                return Expanded(
                  child: Column(
                    children: [
                      Container(
                        width: 40,
                        height: 40,
                        decoration: BoxDecoration(
                          color: item.$2.withValues(alpha: 0.15),
                          shape: BoxShape.circle,
                        ),
                        child: Icon(item.$1, color: item.$2, size: 20),
                      ),
                      const SizedBox(height: 6),
                      Text(item.$3, style: TextStyle(color: AppColors.textMuted, fontSize: 10), textAlign: TextAlign.center),
                      const SizedBox(height: 2),
                      Text(item.$4, style: const TextStyle(color: AppColors.textPrimary, fontSize: 11, fontWeight: FontWeight.bold), textAlign: TextAlign.center),
                    ],
                  ),
                );
              }).toList(),
            ),
          ),
        ),
      ],
    );
  }

  Widget _buildQuickActions(BuildContext context) {
    final actions = [
      (Icons.account_balance_outlined, AppColors.accentGold, 'Bank Transfer', '1-2 days'),
      (Icons.phone_android_rounded, AppColors.info, 'Airtime', 'Instant'),
      (Icons.credit_card_rounded, AppColors.purple, 'Gift Cards', '1-2 days'),
      (Icons.account_balance_wallet_rounded, AppColors.success, 'Mobile Money', '1-2 days'),
    ];

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const Padding(
          padding: EdgeInsets.fromLTRB(16, 0, 16, 10),
          child: Text('Quick Actions', style: TextStyle(color: AppColors.textPrimary, fontSize: 16, fontWeight: FontWeight.w700)),
        ),
        Padding(
          padding: const EdgeInsets.symmetric(horizontal: 16),
          child: Container(
            padding: const EdgeInsets.all(16),
            decoration: BoxDecoration(
              color: AppColors.cardBackground,
              borderRadius: BorderRadius.circular(16),
              border: Border.all(color: AppColors.cardBorder),
            ),
            child: Row(
              children: actions.map((action) {
                return Expanded(
                  child: Column(
                    children: [
                      Container(
                        width: 44,
                        height: 44,
                        decoration: BoxDecoration(
                          color: action.$2.withValues(alpha: 0.12),
                          borderRadius: BorderRadius.circular(12),
                        ),
                        child: Icon(action.$1, color: action.$2, size: 22),
                      ),
                      const SizedBox(height: 6),
                      Text(action.$3, style: const TextStyle(color: AppColors.textPrimary, fontSize: 10, fontWeight: FontWeight.w600), textAlign: TextAlign.center),
                      Text(action.$4, style: TextStyle(color: AppColors.textMuted, fontSize: 9), textAlign: TextAlign.center),
                    ],
                  ),
                );
              }).toList(),
            ),
          ),
        ),
      ],
    );
  }

  Widget _buildRecentTransactions() {
    final txns = [
      (Icons.emoji_events_rounded, AppColors.accentGold, 'Game Win', 'Night Millionaire', '+ ₦50,000', 'Today, 09:23 AM', true),
      (Icons.card_giftcard_rounded, AppColors.purple, 'Streak Bonus (3x)', 'Night Millionaire', '+ ₦5,000', 'Today, 09:23 AM', true),
      (Icons.group_outlined, AppColors.info, 'Referral Bonus', 'From Amaka', '+ ₦3,000', 'Yesterday, 11:15 PM', true),
      (Icons.swap_horiz_rounded, AppColors.error, 'Withdrawal', 'Bank Transfer', '- ₦30,000', 'May 03, 2024, 10:30 AM', false),
      (Icons.payments_outlined, AppColors.success, 'Welcome Bonus', 'Sign Up Bonus', '+ ₦20,000', 'Apr 30, 2024, 08:45 PM', true),
    ];

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Padding(
          padding: const EdgeInsets.fromLTRB(16, 0, 16, 10),
          child: Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              const Text('Recent Transactions', style: TextStyle(color: AppColors.textPrimary, fontSize: 16, fontWeight: FontWeight.w700)),
              Text('View All >', style: TextStyle(color: AppColors.accentGold, fontSize: 13)),
            ],
          ),
        ),
        Padding(
          padding: const EdgeInsets.symmetric(horizontal: 16),
          child: Container(
            decoration: BoxDecoration(
              color: AppColors.cardBackground,
              borderRadius: BorderRadius.circular(16),
              border: Border.all(color: AppColors.cardBorder),
            ),
            child: Column(
              children: txns.asMap().entries.map((e) {
                final i = e.key;
                final t = e.value;
                return Column(
                  children: [
                    Padding(
                      padding: const EdgeInsets.all(14),
                      child: Row(
                        children: [
                          Container(
                            width: 42,
                            height: 42,
                            decoration: BoxDecoration(
                              shape: BoxShape.circle,
                              color: t.$2.withValues(alpha: 0.12),
                            ),
                            child: Icon(t.$1, color: t.$2, size: 20),
                          ),
                          const SizedBox(width: 12),
                          Expanded(
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Text(t.$3, style: const TextStyle(color: AppColors.textPrimary, fontSize: 13, fontWeight: FontWeight.w600)),
                                Text(t.$4, style: TextStyle(color: AppColors.textSecondary, fontSize: 11)),
                              ],
                            ),
                          ),
                          Column(
                            crossAxisAlignment: CrossAxisAlignment.end,
                            children: [
                              Text(
                                t.$5,
                                style: TextStyle(
                                  color: t.$7 ? AppColors.success : AppColors.error,
                                  fontSize: 13,
                                  fontWeight: FontWeight.w700,
                                ),
                              ),
                              Text(t.$6, style: TextStyle(color: AppColors.textMuted, fontSize: 10)),
                            ],
                          ),
                          const SizedBox(width: 6),
                          const Icon(Icons.chevron_right_rounded, color: AppColors.textMuted, size: 18),
                        ],
                      ),
                    ),
                    if (i < txns.length - 1)
                      const Divider(height: 0, color: AppColors.divider, indent: 68),
                  ],
                );
              }).toList(),
            ),
          ),
        ),
      ],
    );
  }

  Widget _buildInviteBanner() {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 16),
      child: Container(
        padding: const EdgeInsets.all(16),
        decoration: BoxDecoration(
          color: AppColors.cardBackground,
          borderRadius: BorderRadius.circular(16),
          border: Border.all(color: AppColors.accentGold.withValues(alpha: 0.3)),
        ),
        child: Row(
          children: [
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const Text(
                    'Invite Friends, Earn More!',
                    style: TextStyle(color: AppColors.textPrimary, fontSize: 15, fontWeight: FontWeight.w700),
                  ),
                  const SizedBox(height: 4),
                  RichText(
                    text: const TextSpan(
                      children: [
                        TextSpan(text: 'Earn up to ', style: TextStyle(color: AppColors.textSecondary, fontSize: 12)),
                        TextSpan(text: '₦1,000 ', style: TextStyle(color: AppColors.accentGold, fontWeight: FontWeight.bold, fontSize: 12)),
                        TextSpan(text: 'for every friend who joins and plays.', style: TextStyle(color: AppColors.textSecondary, fontSize: 12)),
                      ],
                    ),
                  ),
                  const SizedBox(height: 10),
                  Container(
                    padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
                    decoration: BoxDecoration(
                      gradient: const LinearGradient(colors: [Color(0xFFFFCC44), Color(0xFFFFB800)]),
                      borderRadius: BorderRadius.circular(10),
                    ),
                    child: const Row(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        Text('Invite Now', style: TextStyle(color: Colors.black, fontWeight: FontWeight.w800, fontSize: 13)),
                        SizedBox(width: 4),
                        Icon(Icons.arrow_forward_rounded, color: Colors.black, size: 14),
                      ],
                    ),
                  ),
                ],
              ),
            ),
            const SizedBox(width: 10),
            const Icon(Icons.card_giftcard_rounded, color: AppColors.accentGold, size: 60),
          ],
        ),
      ),
    );
  }
}

// ─── Helper Widgets ────────────────────────────────────────────────────────────

class _ActionButton extends StatelessWidget {
  final String label;
  final IconData icon;
  final bool isPrimary;
  final VoidCallback onTap;

  const _ActionButton({
    required this.label,
    required this.icon,
    required this.isPrimary,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        height: 46,
        decoration: BoxDecoration(
          gradient: isPrimary
              ? const LinearGradient(colors: [Color(0xFFFFCC44), Color(0xFFFFB800)])
              : null,
          color: isPrimary ? null : AppColors.backgroundCard,
          borderRadius: BorderRadius.circular(12),
          border: isPrimary ? null : Border.all(color: AppColors.cardBorder),
        ),
        child: Row(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Icon(icon, color: isPrimary ? Colors.black : AppColors.textPrimary, size: 18),
            const SizedBox(width: 6),
            Text(
              label,
              style: TextStyle(
                color: isPrimary ? Colors.black : AppColors.textPrimary,
                fontWeight: FontWeight.w700,
                fontSize: 14,
              ),
            ),
          ],
        ),
      ),
    );
  }
}


