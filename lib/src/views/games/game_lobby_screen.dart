import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import '../../../const/app_colors.dart';
import '../../../common/widgets/nm_button.dart';

class GameLobbyScreen extends StatelessWidget {
  final String gameId;

  const GameLobbyScreen({super.key, required this.gameId});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.background,
      body: SafeArea(
        child: SingleChildScrollView(
          child: Column(
            children: [
              _buildHeader(context),
              _buildPlayerCard(),
              const SizedBox(height: 16),
              _buildCongratsBanner(),
              const SizedBox(height: 16),
              _buildPerfectGameBadge(),
              const SizedBox(height: 16),
              _buildPerformanceGrid(),
              const SizedBox(height: 16),
              _buildRewardBreakdown(),
              const SizedBox(height: 16),
              _buildTopPlayers(),
              const SizedBox(height: 24),
              _buildBottomActions(context),
              const SizedBox(height: 32),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildHeader(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.fromLTRB(16, 12, 16, 0),
      child: Row(
        children: [
          GestureDetector(
            onTap: () => context.go('/home'),
            child: Container(
              width: 38,
              height: 38,
              decoration: BoxDecoration(color: AppColors.cardBackground, borderRadius: BorderRadius.circular(10)),
              child: const Icon(Icons.arrow_back_rounded, color: AppColors.textPrimary, size: 20),
            ),
          ),
          const Expanded(
            child: Column(
              children: [
                Text('NIGHT MILLIONAIRE', style: TextStyle(color: AppColors.textPrimary, fontSize: 15, fontWeight: FontWeight.w900)),
                Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Icon(Icons.circle, color: AppColors.success, size: 8),
                    SizedBox(width: 4),
                    Text('LIVE GAME', style: TextStyle(color: AppColors.success, fontSize: 11)),
                  ],
                ),
              ],
            ),
          ),
          Row(
            children: [
              Container(
                padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 6),
                decoration: BoxDecoration(
                  color: AppColors.cardBackground,
                  borderRadius: BorderRadius.circular(20),
                  border: Border.all(color: AppColors.cardBorder),
                ),
                child: const Row(
                  children: [
                    Icon(Icons.group_outlined, color: AppColors.textSecondary, size: 13),
                    SizedBox(width: 4),
                    Text('12,458 pts', style: TextStyle(color: AppColors.textPrimary, fontSize: 11, fontWeight: FontWeight.w600)),
                  ],
                ),
              ),
              const SizedBox(width: 8),
              const Icon(Icons.ios_share_rounded, color: AppColors.textSecondary),
            ],
          ),
        ],
      ),
    );
  }

  Widget _buildPlayerCard() {
    return Padding(
      padding: const EdgeInsets.fromLTRB(16, 12, 16, 0),
      child: Container(
        padding: const EdgeInsets.all(12),
        decoration: BoxDecoration(
          color: AppColors.cardBackground,
          borderRadius: BorderRadius.circular(14),
          border: Border.all(color: AppColors.cardBorder),
        ),
        child: Row(
          children: [
            Container(
              width: 44,
              height: 44,
              decoration: BoxDecoration(
                shape: BoxShape.circle,
                color: AppColors.accentGoldMuted,
                border: Border.all(color: AppColors.accentGold, width: 2),
              ),
              child: const Icon(Icons.person_rounded, color: AppColors.accentGold, size: 28),
            ),
            const SizedBox(width: 10),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const Text('Umar', style: TextStyle(color: AppColors.textPrimary, fontSize: 14, fontWeight: FontWeight.bold)),
                  const Text('Level 12', style: TextStyle(color: AppColors.accentGold, fontSize: 12)),
                  const SizedBox(height: 3),
                  Row(
                    children: [
                      Expanded(
                        child: ClipRRect(
                          borderRadius: BorderRadius.circular(4),
                          child: const LinearProgressIndicator(
                            value: 0.67,
                            backgroundColor: AppColors.cardBorder,
                            valueColor: AlwaysStoppedAnimation<Color>(AppColors.accentGold),
                            minHeight: 4,
                          ),
                        ),
                      ),
                      const SizedBox(width: 6),
                      Text('2,350 / 3,500 XP', style: TextStyle(color: AppColors.textMuted, fontSize: 9)),
                    ],
                  ),
                ],
              ),
            ),
            const SizedBox(width: 10),
            Column(
              crossAxisAlignment: CrossAxisAlignment.end,
              children: [
                Text('YOUR PRIZE', style: TextStyle(color: AppColors.textMuted, fontSize: 10)),
                const Text('₦250,000', style: TextStyle(color: AppColors.accentGold, fontSize: 16, fontWeight: FontWeight.w900)),
              ],
            ),
            const SizedBox(width: 8),
            Column(
              crossAxisAlignment: CrossAxisAlignment.end,
              children: [
                Text('QUESTION', style: TextStyle(color: AppColors.textMuted, fontSize: 10)),
                const Text('15 / 15', style: TextStyle(color: AppColors.textPrimary, fontSize: 16, fontWeight: FontWeight.w900)),
              ],
            ),
            const SizedBox(width: 8),
            Column(
              children: [
                Text('POWER', style: TextStyle(color: AppColors.textMuted, fontSize: 9)),
                Row(
                  children: [
                    const Icon(Icons.bolt_rounded, color: AppColors.accentGold, size: 14),
                    const Text('ON', style: TextStyle(color: AppColors.textPrimary, fontSize: 12, fontWeight: FontWeight.bold)),
                  ],
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildCongratsBanner() {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 16),
      child: Container(
        width: double.infinity,
        padding: const EdgeInsets.all(20),
        decoration: BoxDecoration(
          color: AppColors.cardBackground,
          borderRadius: BorderRadius.circular(20),
          border: Border.all(color: AppColors.accentGold.withValues(alpha: 0.3)),
        ),
        child: Row(
          children: [
            const Icon(Icons.emoji_events_rounded, color: AppColors.accentGold, size: 80),
            const SizedBox(width: 16),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const Text(
                    'Congratulations!',
                    style: TextStyle(color: AppColors.textPrimary, fontSize: 20, fontWeight: FontWeight.w800),
                  ),
                  const Text(
                    'You did it! 🎉',
                    style: TextStyle(color: AppColors.success, fontSize: 16, fontWeight: FontWeight.w700),
                  ),
                  const SizedBox(height: 4),
                  const Text(
                    'You have completed',
                    style: TextStyle(color: AppColors.textSecondary, fontSize: 13),
                  ),
                  const Text(
                    'Night Millionaire',
                    style: TextStyle(color: AppColors.textPrimary, fontSize: 14, fontWeight: FontWeight.bold),
                  ),
                  const SizedBox(height: 10),
                  Container(
                    padding: const EdgeInsets.all(10),
                    decoration: BoxDecoration(
                      color: AppColors.backgroundCard,
                      borderRadius: BorderRadius.circular(10),
                      border: Border.all(color: AppColors.cardBorder),
                    ),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text('YOUR TOTAL SCORE', style: TextStyle(color: AppColors.textMuted, fontSize: 10)),
                        const Text(
                          '15,000 pts',
                          style: TextStyle(color: AppColors.success, fontSize: 20, fontWeight: FontWeight.w900),
                        ),
                      ],
                    ),
                  ),
                  const SizedBox(height: 10),
                  GestureDetector(
                    child: Container(
                      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 10),
                      decoration: BoxDecoration(
                        gradient: const LinearGradient(colors: [Color(0xFFFFCC44), Color(0xFFFFB800)]),
                        borderRadius: BorderRadius.circular(10),
                      ),
                      child: const Row(
                        mainAxisSize: MainAxisSize.min,
                        children: [
                          Icon(Icons.account_balance_wallet_rounded, color: Colors.black, size: 16),
                          SizedBox(width: 6),
                          Text('CLAIM YOUR PRIZE', style: TextStyle(color: Colors.black, fontWeight: FontWeight.w800, fontSize: 13)),
                        ],
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildPerfectGameBadge() {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 16),
      child: Container(
        padding: const EdgeInsets.all(12),
        decoration: BoxDecoration(
          color: AppColors.cardBackground,
          borderRadius: BorderRadius.circular(14),
          border: Border.all(color: AppColors.cardBorder),
        ),
        child: Row(
          children: [
            const Icon(Icons.verified_rounded, color: AppColors.success, size: 24),
            const SizedBox(width: 10),
            Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const Text('Perfect Game!', style: TextStyle(color: AppColors.success, fontWeight: FontWeight.bold, fontSize: 14)),
                Text('You answered all questions correctly.', style: TextStyle(color: AppColors.textSecondary, fontSize: 12)),
              ],
            ),
            const Spacer(),
            Container(
              padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
              decoration: BoxDecoration(
                color: AppColors.backgroundCard,
                borderRadius: BorderRadius.circular(10),
                border: Border.all(color: AppColors.cardBorder),
              ),
              child: const Row(
                children: [
                  Icon(Icons.ios_share_rounded, color: AppColors.textSecondary, size: 16),
                  SizedBox(width: 4),
                  Text('Share Result', style: TextStyle(color: AppColors.textSecondary, fontSize: 12)),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildPerformanceGrid() {
    final stats = [
      (Icons.check_circle_outline_rounded, AppColors.success, '15 / 15', 'Correct'),
      (Icons.timer_outlined, AppColors.accentGold, '07:32', 'Time Taken'),
      (Icons.gps_fixed_rounded, AppColors.info, '100%', 'Accuracy'),
      (Icons.local_fire_department_rounded, AppColors.purple, '5', 'Max Streak'),
      (Icons.star_outline_rounded, AppColors.accentGold, '15,000', 'Points Earned'),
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
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const Text('YOUR PERFORMANCE', style: TextStyle(color: AppColors.textPrimary, fontSize: 13, fontWeight: FontWeight.w800)),
            const SizedBox(height: 16),
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceAround,
              children: stats.map((s) {
                return Column(
                  children: [
                    Icon(s.$1, color: s.$2, size: 24),
                    const SizedBox(height: 4),
                    Text(s.$3, style: const TextStyle(color: AppColors.textPrimary, fontSize: 14, fontWeight: FontWeight.w700)),
                    Text(s.$4, style: TextStyle(color: AppColors.textSecondary, fontSize: 10)),
                  ],
                );
              }).toList(),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildRewardBreakdown() {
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
          children: [
            const Icon(Icons.payments_outlined, color: AppColors.success, size: 48),
            const SizedBox(width: 16),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const Text('REWARD BREAKDOWN', style: TextStyle(color: AppColors.textPrimary, fontSize: 12, fontWeight: FontWeight.w800)),
                  const SizedBox(height: 10),
                  _RewardRow(label: 'Base Prize', value: '₦200,000', isBonus: false),
                  _RewardRow(label: 'Perfect Bonus (100%)', value: '+ ₦30,000', isBonus: true),
                  _RewardRow(label: 'Streak Bonus (5x)', value: '+ ₦20,000', isBonus: true),
                  const Divider(color: AppColors.divider),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      const Text('Total Winnings', style: TextStyle(color: AppColors.textPrimary, fontSize: 13, fontWeight: FontWeight.bold)),
                      const Text('₦250,000', style: TextStyle(color: AppColors.accentGold, fontSize: 15, fontWeight: FontWeight.w900)),
                    ],
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildTopPlayers() {
    final players = [
      {'name': 'Tosin', 'pts': '25,000', 'rank': 1},
      {'name': 'Amaka', 'pts': '22,500', 'rank': 2},
      {'name': 'Umar', 'pts': '15,000', 'rank': 3},
      {'name': 'David', 'pts': '14,600', 'rank': 4},
      {'name': 'Blessing', 'pts': '13,800', 'rank': 5},
    ];

    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 16),
      child: Container(
        padding: const EdgeInsets.all(14),
        decoration: BoxDecoration(
          color: AppColors.cardBackground,
          borderRadius: BorderRadius.circular(16),
          border: Border.all(color: AppColors.cardBorder),
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                const Text("TODAY'S TOP PLAYERS", style: TextStyle(color: AppColors.textPrimary, fontSize: 12, fontWeight: FontWeight.w800)),
                Text('View Leaderboard >', style: TextStyle(color: AppColors.accentGold, fontSize: 11)),
              ],
            ),
            const SizedBox(height: 12),
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceAround,
              children: players.map((p) {
                final rank = p['rank'] as int;
                final isYou = p['name'] == 'Umar';
                return Column(
                  children: [
                    Stack(
                      alignment: Alignment.topCenter,
                      children: [
                        Container(
                          margin: const EdgeInsets.only(top: 8),
                          width: 52,
                          height: 52,
                          decoration: BoxDecoration(
                            shape: BoxShape.circle,
                            color: isYou ? AppColors.accentGoldMuted : AppColors.cardBackgroundLight,
                            border: Border.all(color: isYou ? AppColors.accentGold : AppColors.cardBorder, width: 2),
                          ),
                          child: const Icon(Icons.person_rounded, color: AppColors.textSecondary, size: 30),
                        ),
                        Container(
                          width: 20,
                          height: 20,
                          decoration: BoxDecoration(
                            shape: BoxShape.circle,
                            color: _rankColor(rank),
                          ),
                          child: Center(child: Text('$rank', style: const TextStyle(color: Colors.white, fontSize: 10, fontWeight: FontWeight.bold))),
                        ),
                      ],
                    ),
                    const SizedBox(height: 4),
                    Text(
                      p['name'] as String,
                      style: TextStyle(
                        color: isYou ? AppColors.accentGold : AppColors.textPrimary,
                        fontSize: 10,
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                    Text('${p['pts']} pts', style: TextStyle(color: AppColors.accentGold, fontSize: 9)),
                  ],
                );
              }).toList(),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildBottomActions(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 16),
      child: Row(
        children: [
          Expanded(
            child: NMButton.outlined(
              text: 'PLAY AGAIN',
              icon: Icons.replay_rounded,
              onPressed: () => context.go('/home'),
            ),
          ),
          const SizedBox(width: 12),
          Expanded(
            child: NMButton(
              text: 'BACK TO HOME',
              icon: Icons.home_rounded,
              onPressed: () => context.go('/home'),
            ),
          ),
        ],
      ),
    );
  }

  Color _rankColor(int rank) {
    switch (rank) {
      case 1: return AppColors.accentGold;
      case 2: return AppColors.textSecondary;
      case 3: return const Color(0xFFCD7F32);
      default: return AppColors.cardBackgroundLight;
    }
  }
}

class _RewardRow extends StatelessWidget {
  final String label;
  final String value;
  final bool isBonus;

  const _RewardRow({required this.label, required this.value, required this.isBonus});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 4),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Text(label, style: TextStyle(color: isBonus ? AppColors.success : AppColors.textSecondary, fontSize: 12)),
          Text(value, style: TextStyle(color: isBonus ? AppColors.success : AppColors.textPrimary, fontSize: 12, fontWeight: FontWeight.w600)),
        ],
      ),
    );
  }
}
