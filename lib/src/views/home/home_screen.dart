import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../../../const/app_colors.dart';
import 'home_content_screen.dart';
import '../games/games_screen.dart';
import '../wallet/wallet_screen.dart';
import '../rewards/rewards_screen.dart';
import '../profile/profile_screen.dart';

final bottomNavIndexProvider = StateProvider<int>((ref) => 0);

class HomeScreen extends ConsumerWidget {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final currentIndex = ref.watch(bottomNavIndexProvider);

    final screens = const [
      HomeContentScreen(),
      GamesScreen(),
      WalletScreen(),
      RewardsScreen(),
      ProfileScreen(),
    ];

    return Scaffold(
      backgroundColor: AppColors.background,
      body: IndexedStack(
        index: currentIndex,
        children: screens,
      ),
      bottomNavigationBar: Container(
        decoration: BoxDecoration(
          color: AppColors.cardBackground,
          border: const Border(
            top: BorderSide(color: AppColors.divider, width: 0.5),
          ),
        ),
        child: SafeArea(
          top: false,
          child: Padding(
            padding: const EdgeInsets.symmetric(vertical: 4),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceAround,
              children: [
                _NavItem(icon: Icons.home_rounded, label: 'Home', index: 0, currentIndex: currentIndex, ref: ref),
                _NavItem(icon: Icons.sports_esports_rounded, label: 'Games', index: 1, currentIndex: currentIndex, ref: ref),
                _NavItem(icon: Icons.account_balance_wallet_rounded, label: 'Wallet', index: 2, currentIndex: currentIndex, ref: ref),
                _NavItem(icon: Icons.card_giftcard_rounded, label: 'Rewards', index: 3, currentIndex: currentIndex, ref: ref),
                _NavItem(icon: Icons.person_rounded, label: 'Profile', index: 4, currentIndex: currentIndex, ref: ref),
              ],
            ),
          ),
        ),
      ),
    );
  }
}

class _NavItem extends StatelessWidget {
  final IconData icon;
  final String label;
  final int index;
  final int currentIndex;
  final WidgetRef ref;

  const _NavItem({
    required this.icon,
    required this.label,
    required this.index,
    required this.currentIndex,
    required this.ref,
  });

  @override
  Widget build(BuildContext context) {
    final isActive = currentIndex == index;
    return GestureDetector(
      onTap: () => ref.read(bottomNavIndexProvider.notifier).state = index,
      behavior: HitTestBehavior.opaque,
      child: SizedBox(
        width: 64,
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Icon(
              icon,
              color: isActive ? AppColors.accentGold : AppColors.textMuted,
              size: 26,
            ),
            const SizedBox(height: 2),
            Text(
              label,
              style: TextStyle(
                fontSize: 11,
                fontWeight: isActive ? FontWeight.w600 : FontWeight.normal,
                color: isActive ? AppColors.accentGold : AppColors.textMuted,
              ),
            ),
          ],
        ),
      ),
    );
  }
}
