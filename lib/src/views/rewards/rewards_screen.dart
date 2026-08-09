import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../../../const/app_colors.dart';

class RewardsScreen extends ConsumerStatefulWidget {
  const RewardsScreen({super.key});

  @override
  ConsumerState<RewardsScreen> createState() => _RewardsScreenState();
}

class _RewardsScreenState extends ConsumerState<RewardsScreen> {
  int _selectedCategory = 0;
  final _categories = ['All Rewards', 'Cash & Wallet', 'Gift Cards', 'Gadgets', 'Lifestyle'];

  @override
  Widget build(BuildContext context) {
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
                    _buildPointsCard(),
                    const SizedBox(height: 20),
                    _buildCategories(),
                    const SizedBox(height: 20),
                    _buildFeaturedRewards(),
                    const SizedBox(height: 20),
                    _buildMoreRewards(),
                    const SizedBox(height: 16),
                    _buildTrustRow(),
                    const SizedBox(height: 24),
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
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const Text('Rewards', style: TextStyle(color: AppColors.textPrimary, fontSize: 26, fontWeight: FontWeight.w800)),
                Text('Win games, earn points and redeem amazing prizes', style: TextStyle(color: AppColors.textSecondary, fontSize: 12), maxLines: 1, overflow: TextOverflow.ellipsis),
              ],
            ),
          ),
          const SizedBox(width: 12),
          Container(
            padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 7),
            decoration: BoxDecoration(
              color: AppColors.cardBackground,
              borderRadius: BorderRadius.circular(20),
              border: Border.all(color: AppColors.cardBorder),
            ),
            child: const Row(
              children: [
                Icon(Icons.star_rounded, color: AppColors.accentGold, size: 16),
                SizedBox(width: 4),
                Text('15,000 pts', style: TextStyle(color: AppColors.textPrimary, fontSize: 12, fontWeight: FontWeight.w600)),
                SizedBox(width: 4),
                Icon(Icons.chevron_right_rounded, color: AppColors.textMuted, size: 16),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildPointsCard() {
    return Padding(
      padding: const EdgeInsets.fromLTRB(16, 16, 16, 0),
      child: Container(
        padding: const EdgeInsets.all(20),
        decoration: BoxDecoration(
          color: AppColors.cardBackground,
          borderRadius: BorderRadius.circular(20),
          border: Border.all(color: AppColors.accentGold.withValues(alpha: 0.2)),
        ),
        child: Row(
          children: [
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text('YOUR POINTS BALANCE', style: TextStyle(color: AppColors.textSecondary, fontSize: 11, letterSpacing: 0.5)),
                  const SizedBox(height: 4),
                  const Text(
                    '15,000 pts',
                    style: TextStyle(color: AppColors.accentGold, fontSize: 30, fontWeight: FontWeight.w900),
                  ),
                  const SizedBox(height: 4),
                  Text('Keep playing to earn more points', style: TextStyle(color: AppColors.textSecondary, fontSize: 11)),
                  const SizedBox(height: 14),
                  Row(
                    children: [
                      Container(
                        width: 28,
                        height: 28,
                        decoration: BoxDecoration(
                          shape: BoxShape.circle,
                          border: Border.all(color: AppColors.accentGold, width: 1.5),
                        ),
                        child: const Center(child: Text('12', style: TextStyle(color: AppColors.accentGold, fontSize: 10, fontWeight: FontWeight.bold))),
                      ),
                      const SizedBox(width: 8),
                      Expanded(
                        child: ClipRRect(
                          borderRadius: BorderRadius.circular(4),
                          child: LinearProgressIndicator(
                            value: 0.6,
                            backgroundColor: AppColors.cardBorder,
                            valueColor: const AlwaysStoppedAnimation<Color>(AppColors.accentGold),
                            minHeight: 6,
                          ),
                        ),
                      ),
                      const SizedBox(width: 8),
                      Container(
                        width: 28,
                        height: 28,
                        decoration: BoxDecoration(
                          shape: BoxShape.circle,
                          border: Border.all(color: AppColors.cardBorder, width: 1.5),
                        ),
                        child: const Center(child: Text('13', style: TextStyle(color: AppColors.textSecondary, fontSize: 10))),
                      ),
                    ],
                  ),
                  const SizedBox(height: 4),
                  Text('2,500 pts to next level', style: TextStyle(color: AppColors.textMuted, fontSize: 11)),
                ],
              ),
            ),
            const SizedBox(width: 16),
            const Icon(Icons.card_giftcard_rounded, color: AppColors.accentGold, size: 80),
          ],
        ),
      ),
    );
  }

  Widget _buildCategories() {
    final icons = [
      Icons.card_giftcard_rounded,
      Icons.account_balance_wallet_rounded,
      Icons.credit_card_rounded,
      Icons.headphones_rounded,
      Icons.shopping_bag_rounded,
    ];

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const Padding(
          padding: EdgeInsets.fromLTRB(16, 0, 16, 10),
          child: Text('REDEEM CATEGORIES', style: TextStyle(color: AppColors.textPrimary, fontSize: 13, fontWeight: FontWeight.w800, letterSpacing: 0.5)),
        ),
        SizedBox(
          height: 72,
          child: ListView.builder(
            scrollDirection: Axis.horizontal,
            padding: const EdgeInsets.only(left: 16),
            itemCount: _categories.length,
            itemBuilder: (context, i) {
              final isSelected = i == _selectedCategory;
              return GestureDetector(
                onTap: () => setState(() => _selectedCategory = i),
                child: AnimatedContainer(
                  duration: const Duration(milliseconds: 200),
                  margin: const EdgeInsets.only(right: 10),
                  padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 10),
                  decoration: BoxDecoration(
                    color: isSelected ? AppColors.accentGoldMuted : AppColors.cardBackground,
                    borderRadius: BorderRadius.circular(14),
                    border: Border.all(
                      color: isSelected ? AppColors.accentGold : AppColors.cardBorder,
                      width: isSelected ? 1.5 : 1,
                    ),
                  ),
                  child: Column(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      Icon(icons[i], color: isSelected ? AppColors.accentGold : AppColors.textSecondary, size: 22),
                      const SizedBox(height: 4),
                      Text(
                        _categories[i],
                        style: TextStyle(
                          color: isSelected ? AppColors.accentGold : AppColors.textSecondary,
                          fontSize: 11,
                          fontWeight: isSelected ? FontWeight.w600 : FontWeight.normal,
                        ),
                      ),
                    ],
                  ),
                ),
              );
            },
          ),
        ),
      ],
    );
  }

  Widget _buildFeaturedRewards() {
    final rewards = [
      ('POPULAR', AppColors.accentGold, Icons.payments_outlined, '₦10,000 Cash', '20,000 pts'),
      ('HOT', AppColors.error, Icons.shopping_bag_rounded, 'Amazon Gift Card', '15,000 pts'),
      ('TRENDING', AppColors.success, Icons.headphones_rounded, 'Apple AirPods Pro', '120,000 pts'),
    ];

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Padding(
          padding: const EdgeInsets.fromLTRB(16, 0, 16, 10),
          child: Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              const Text('FEATURED REWARDS', style: TextStyle(color: AppColors.textPrimary, fontSize: 13, fontWeight: FontWeight.w800, letterSpacing: 0.5)),
              Text('View All >', style: TextStyle(color: AppColors.accentGold, fontSize: 12)),
            ],
          ),
        ),
        SizedBox(
          height: 240,
          child: ListView.builder(
            scrollDirection: Axis.horizontal,
            padding: const EdgeInsets.only(left: 16),
            itemCount: rewards.length,
            itemBuilder: (context, i) {
              final r = rewards[i];
              return Container(
                width: 160,
                margin: const EdgeInsets.only(right: 12),
                decoration: BoxDecoration(
                  color: AppColors.cardBackground,
                  borderRadius: BorderRadius.circular(16),
                  border: Border.all(color: AppColors.cardBorder),
                ),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    // Image area
                    Container(
                      height: 110,
                      decoration: BoxDecoration(
                        color: r.$2.withValues(alpha: 0.1),
                        borderRadius: const BorderRadius.vertical(top: Radius.circular(16)),
                      ),
                      child: Stack(
                        children: [
                          Center(child: Icon(r.$3, color: r.$2, size: 56)),
                          Positioned(
                            top: 8,
                            left: 8,
                            child: Container(
                              padding: const EdgeInsets.symmetric(horizontal: 6, vertical: 3),
                              decoration: BoxDecoration(
                                color: r.$2,
                                borderRadius: BorderRadius.circular(6),
                              ),
                              child: Text(r.$1, style: const TextStyle(color: Colors.white, fontSize: 9, fontWeight: FontWeight.w800)),
                            ),
                          ),
                        ],
                      ),
                    ),
                    Padding(
                      padding: const EdgeInsets.all(12),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(r.$4, style: const TextStyle(color: AppColors.textPrimary, fontSize: 13, fontWeight: FontWeight.w700)),
                          const SizedBox(height: 3),
                          Text(r.$5, style: const TextStyle(color: AppColors.accentGold, fontSize: 12, fontWeight: FontWeight.bold)),
                          const SizedBox(height: 8),
                          GestureDetector(
                            child: Container(
                              width: double.infinity,
                              padding: const EdgeInsets.symmetric(vertical: 8),
                              decoration: BoxDecoration(
                                color: AppColors.accentGold,
                                borderRadius: BorderRadius.circular(8),
                              ),
                              child: const Text('Redeem', textAlign: TextAlign.center, style: TextStyle(color: Colors.black, fontWeight: FontWeight.w700, fontSize: 12)),
                            ),
                          ),
                        ],
                      ),
                    ),
                  ],
                ),
              );
            },
          ),
        ),
        const SizedBox(height: 8),
        // Page dots
        Row(
          mainAxisAlignment: MainAxisAlignment.center,
          children: List.generate(4, (i) {
            return AnimatedContainer(
              duration: const Duration(milliseconds: 200),
              margin: const EdgeInsets.symmetric(horizontal: 3),
              width: i == 0 ? 16 : 6,
              height: 6,
              decoration: BoxDecoration(
                color: i == 0 ? AppColors.accentGold : AppColors.cardBorder,
                borderRadius: BorderRadius.circular(3),
              ),
            );
          }),
        ),
      ],
    );
  }

  Widget _buildMoreRewards() {
    final rewards = [
      (Icons.sports_esports_rounded, 'Google Play Gift Card', '₦5,000', '10,000 pts'),
      (Icons.phone_iphone_rounded, 'App Store Gift Card', '₦5,000', '10,000 pts'),
      (Icons.smartphone_rounded, 'iPhone 15 (128GB)', '500,000 pts', '500,000 pts'),
    ];

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Padding(
          padding: const EdgeInsets.fromLTRB(16, 0, 16, 10),
          child: Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              const Text('MORE REWARDS', style: TextStyle(color: AppColors.textPrimary, fontSize: 13, fontWeight: FontWeight.w800, letterSpacing: 0.5)),
              Text('View All >', style: TextStyle(color: AppColors.accentGold, fontSize: 12)),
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
              children: rewards.asMap().entries.map((e) {
                final i = e.key;
                final r = e.value;
                return Column(
                  children: [
                    Padding(
                      padding: const EdgeInsets.all(14),
                      child: Row(
                        children: [
                          Container(
                            width: 48,
                            height: 48,
                            decoration: BoxDecoration(
                              color: AppColors.backgroundCard,
                              borderRadius: BorderRadius.circular(10),
                              border: Border.all(color: AppColors.cardBorder),
                            ),
                            child: Icon(r.$1, color: AppColors.accentGold, size: 26),
                          ),
                          const SizedBox(width: 12),
                          Expanded(
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Text(r.$2, style: const TextStyle(color: AppColors.textPrimary, fontSize: 13, fontWeight: FontWeight.w600)),
                                Text(r.$3, style: TextStyle(color: AppColors.textSecondary, fontSize: 11)),
                              ],
                            ),
                          ),
                          Text(r.$4, style: const TextStyle(color: AppColors.accentGold, fontSize: 12, fontWeight: FontWeight.bold)),
                          const SizedBox(width: 6),
                          const Icon(Icons.chevron_right_rounded, color: AppColors.textMuted, size: 18),
                        ],
                      ),
                    ),
                    if (i < rewards.length - 1) const Divider(height: 0, color: AppColors.divider, indent: 74),
                  ],
                );
              }).toList(),
            ),
          ),
        ),
      ],
    );
  }

  Widget _buildTrustRow() {
    final items = [
      (Icons.verified_user_outlined, AppColors.accentGold, '100% Secure', 'Safe & trusted\nredemption'),
      (Icons.bolt_rounded, AppColors.accentGold, 'Instant Delivery', 'Most rewards\ndelivered instantly'),
      (Icons.loop_rounded, AppColors.accentGold, 'Easy & Simple', 'Redeem in just\na few taps'),
    ];

    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 16),
      child: Container(
        padding: const EdgeInsets.all(16),
        decoration: BoxDecoration(
          color: AppColors.cardBackground,
          borderRadius: BorderRadius.circular(16),
          border: Border.all(color: AppColors.accentGold.withValues(alpha: 0.2)),
        ),
        child: Row(
          children: items.map((item) {
            return Expanded(
              child: Column(
                children: [
                  Icon(item.$1, color: item.$2, size: 22),
                  const SizedBox(height: 6),
                  Text(item.$3, style: const TextStyle(color: AppColors.textPrimary, fontSize: 11, fontWeight: FontWeight.bold), textAlign: TextAlign.center),
                  const SizedBox(height: 2),
                  Text(item.$4, style: TextStyle(color: AppColors.textMuted, fontSize: 9), textAlign: TextAlign.center),
                ],
              ),
            );
          }).toList(),
        ),
      ),
    );
  }
}
