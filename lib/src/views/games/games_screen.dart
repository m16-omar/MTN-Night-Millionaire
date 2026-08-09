import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import '../../../const/app_colors.dart';

class GamesScreen extends ConsumerStatefulWidget {
  const GamesScreen({super.key});

  @override
  ConsumerState<GamesScreen> createState() => _GamesScreenState();
}

class _GamesScreenState extends ConsumerState<GamesScreen>
    with SingleTickerProviderStateMixin {
  late TabController _tabController;

  @override
  void initState() {
    super.initState();
    _tabController = TabController(length: 4, vsync: this);
  }

  @override
  void dispose() {
    _tabController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.background,
      body: SafeArea(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            _buildAppBar(context),
            Expanded(
              child: SingleChildScrollView(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    _buildHeroBanner(),
                    _buildUserCard(),
                    _buildTabBar(),
                    _buildLiveGamesSection(context),
                    const SizedBox(height: 20),
                    _buildMoreWaysToPlay(),
                    const SizedBox(height: 16),
                    _buildBottomSection(),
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

  Widget _buildAppBar(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.fromLTRB(16, 12, 16, 0),
      child: Row(
        children: [
          GestureDetector(
            onTap: () => context.pop(),
            child: Container(
              width: 40,
              height: 40,
              decoration: BoxDecoration(
                color: AppColors.cardBackground,
                borderRadius: BorderRadius.circular(10),
              ),
              child: const Icon(Icons.arrow_back_rounded, color: AppColors.textPrimary, size: 22),
            ),
          ),
          const Expanded(
            child: Text(
              'GAMES',
              textAlign: TextAlign.center,
              style: TextStyle(
                color: AppColors.textPrimary,
                fontSize: 18,
                fontWeight: FontWeight.w900,
                letterSpacing: 2,
              ),
            ),
          ),
          Stack(
            children: [
              const Icon(Icons.notifications_outlined, color: AppColors.textPrimary, size: 28),
              Positioned(
                top: 0,
                right: 0,
                child: Container(
                  width: 16,
                  height: 16,
                  decoration: const BoxDecoration(color: AppColors.error, shape: BoxShape.circle),
                  child: const Center(
                    child: Text('3', style: TextStyle(color: Colors.white, fontSize: 9, fontWeight: FontWeight.bold)),
                  ),
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }

  Widget _buildHeroBanner() {
    return Padding(
      padding: const EdgeInsets.fromLTRB(16, 12, 16, 0),
      child: Container(
        height: 120,
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(16),
          gradient: LinearGradient(
            colors: [
              const Color(0xFF1A1200),
              AppColors.accentGold.withValues(alpha: 0.15),
            ],
            begin: Alignment.centerLeft,
            end: Alignment.centerRight,
          ),
          border: Border.all(color: AppColors.accentGold.withValues(alpha: 0.3)),
        ),
        child: Row(
          children: [
            Expanded(
              child: Padding(
                padding: const EdgeInsets.all(16),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  mainAxisAlignment: MainAxisAlignment.center,
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    RichText(
                      text: const TextSpan(
                        children: [
                          TextSpan(
                            text: 'BILLI',
                            style: TextStyle(color: AppColors.textPrimary, fontSize: 16, fontWeight: FontWeight.w900),
                          ),
                          TextSpan(
                            text: 'O',
                            style: TextStyle(color: AppColors.accentGold, fontSize: 16, fontWeight: FontWeight.w900),
                          ),
                          TextSpan(
                            text: 'NAIRE',
                            style: TextStyle(color: AppColors.textPrimary, fontSize: 16, fontWeight: FontWeight.w900),
                          ),
                        ],
                      ),
                    ),
                    const Text(
                      'GAME SHOW',
                      style: TextStyle(color: AppColors.accentGold, fontSize: 12, fontWeight: FontWeight.w700),
                    ),
                    Row(
                      children: [
                        Text('Powered by ', style: TextStyle(color: AppColors.textMuted, fontSize: 9)),
                        Container(
                          padding: const EdgeInsets.symmetric(horizontal: 4, vertical: 1),
                          decoration: BoxDecoration(
                            color: AppColors.accentGold,
                            borderRadius: BorderRadius.circular(8),
                          ),
                          child: const Text('MTN', style: TextStyle(color: Colors.black, fontSize: 9, fontWeight: FontWeight.w900)),
                        ),
                      ],
                    ),
                  ],
                ),
              ),
            ),
            Padding(
              padding: const EdgeInsets.all(16),
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                mainAxisSize: MainAxisSize.min,
                crossAxisAlignment: CrossAxisAlignment.end,
                children: [
                  const Text(
                    'WIN BIG.',
                    style: TextStyle(color: AppColors.textPrimary, fontSize: 16, fontWeight: FontWeight.w900),
                  ),
                  const Text(
                    'BE A BILLIONAIRE!',
                    style: TextStyle(color: AppColors.accentGold, fontSize: 11, fontWeight: FontWeight.w800),
                  ),
                  const SizedBox(height: 4),
                  const Icon(Icons.emoji_events_rounded, color: AppColors.accentGold, size: 28),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildUserCard() {
    return Padding(
      padding: const EdgeInsets.fromLTRB(16, 12, 16, 0),
      child: Container(
        padding: const EdgeInsets.all(14),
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
              child: const Icon(Icons.person_rounded, color: AppColors.accentGold, size: 26),
            ),
            const SizedBox(width: 10),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const Text(
                    'Hello, Umar! 👋',
                    style: TextStyle(color: AppColors.textPrimary, fontSize: 14, fontWeight: FontWeight.bold),
                  ),
                  Row(
                    children: [
                      const Text('Level 12', style: TextStyle(color: AppColors.accentGold, fontSize: 12, fontWeight: FontWeight.w600)),
                      Text(' · Quiz Master', style: TextStyle(color: AppColors.textSecondary, fontSize: 12)),
                    ],
                  ),
                  const SizedBox(height: 4),
                  Row(
                    children: [
                      Expanded(
                        child: ClipRRect(
                          borderRadius: BorderRadius.circular(4),
                          child: LinearProgressIndicator(
                            value: 0.78,
                            backgroundColor: AppColors.cardBorder,
                            valueColor: const AlwaysStoppedAnimation<Color>(AppColors.accentGold),
                            minHeight: 5,
                          ),
                        ),
                      ),
                      const SizedBox(width: 8),
                      Text(
                        '2,350 / 3,000 XP',
                        style: TextStyle(color: AppColors.textMuted, fontSize: 10),
                      ),
                    ],
                  ),
                ],
              ),
            ),
            const SizedBox(width: 10),
            Column(
              crossAxisAlignment: CrossAxisAlignment.end,
              children: [
                Text('Wallet Balance', style: TextStyle(color: AppColors.textSecondary, fontSize: 10)),
                const Text(
                  '₦24,560.00',
                  style: TextStyle(color: AppColors.textPrimary, fontSize: 14, fontWeight: FontWeight.bold),
                ),
              ],
            ),
            const SizedBox(width: 6),
            Container(
              width: 32,
              height: 32,
              decoration: BoxDecoration(color: AppColors.accentGold, borderRadius: BorderRadius.circular(8)),
              child: const Icon(Icons.add_rounded, color: Colors.black, size: 20),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildTabBar() {
    return Padding(
      padding: const EdgeInsets.fromLTRB(16, 16, 16, 0),
      child: Container(
        decoration: BoxDecoration(
          color: AppColors.cardBackground,
          borderRadius: BorderRadius.circular(12),
          border: Border.all(color: AppColors.cardBorder),
        ),
        child: TabBar(
          controller: _tabController,
          isScrollable: true,
          tabAlignment: TabAlignment.start,
          indicator: const UnderlineTabIndicator(
            borderSide: BorderSide(color: AppColors.accentGold, width: 2),
            insets: EdgeInsets.symmetric(horizontal: 4),
          ),
          labelColor: AppColors.accentGold,
          unselectedLabelColor: AppColors.textSecondary,
          labelStyle: const TextStyle(fontSize: 12, fontWeight: FontWeight.w700),
          unselectedLabelStyle: const TextStyle(fontSize: 12, fontWeight: FontWeight.normal),
          dividerColor: Colors.transparent,
          tabs: const [
            Tab(
              child: Row(
                children: [
                  Icon(Icons.wifi_tethering_rounded, size: 14),
                  SizedBox(width: 4),
                  Text('LIVE GAMES'),
                ],
              ),
            ),
            Tab(
              child: Row(
                children: [
                  Icon(Icons.calendar_today_rounded, size: 14),
                  SizedBox(width: 4),
                  Text('DAILY QUIZ'),
                ],
              ),
            ),
            Tab(
              child: Row(
                children: [
                  Icon(Icons.menu_book_rounded, size: 14),
                  SizedBox(width: 4),
                  Text('PRACTICE'),
                ],
              ),
            ),
            Tab(
              child: Row(
                children: [
                  Icon(Icons.person_rounded, size: 14),
                  SizedBox(width: 4),
                  Text('MY GAMES'),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildLiveGamesSection(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Padding(
          padding: const EdgeInsets.fromLTRB(16, 16, 16, 10),
          child: Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              const Text(
                'LIVE GAMES NOW',
                style: TextStyle(color: AppColors.textPrimary, fontSize: 14, fontWeight: FontWeight.w800),
              ),
              Text('View All', style: TextStyle(color: AppColors.accentGold, fontSize: 13, fontWeight: FontWeight.w600)),
            ],
          ),
        ),
        SizedBox(
          height: 200,
          child: ListView(
            scrollDirection: Axis.horizontal,
            padding: const EdgeInsets.only(left: 16),
            children: [
              _LiveGameCard(
                context: context,
                title: 'Night Millionaire',
                prize: '₦1,000,000',
                time: '8:00 PM',
                players: '12,458+',
                entry: 'Free',
                description: 'Answer 15 questions correctly and stand a chance to win up to ₦1,000,000!',
                onJoin: () => context.push('/game-details', extra: '1'),
              ),
              const SizedBox(width: 12),
              _LiveGameCard(
                context: context,
                title: 'Speed Cash',
                prize: '₦200,000',
                time: '9:00 PM',
                players: '5,200+',
                entry: 'Free',
                description: 'Fast-paced quiz, 5 questions, huge rewards for the fastest fingers!',
                onJoin: () => context.push('/game-details', extra: '2'),
              ),
              const SizedBox(width: 16),
            ],
          ),
        ),
      ],
    );
  }

  Widget _buildMoreWaysToPlay() {
    final items = [
      (Icons.calendar_today_rounded, 'Daily Quiz', 'Play daily &\nearn points', AppColors.success),
      (Icons.timer_rounded, 'Quick Play', '5 questions,\nfast rewards', AppColors.purple),
      (Icons.rotate_right_rounded, 'Spin & Win', 'Spin the wheel\nand win prizes', AppColors.accentGold),
      (Icons.shield_rounded, 'Challenge', 'Challenge friends\n& win more', AppColors.info),
    ];

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const Padding(
          padding: EdgeInsets.fromLTRB(16, 0, 16, 10),
          child: Text(
            'MORE WAYS TO PLAY',
            style: TextStyle(color: AppColors.textPrimary, fontSize: 14, fontWeight: FontWeight.w800),
          ),
        ),
        Padding(
          padding: const EdgeInsets.symmetric(horizontal: 16),
          child: GridView.count(
            crossAxisCount: 4,
            shrinkWrap: true,
            physics: const NeverScrollableScrollPhysics(),
            crossAxisSpacing: 10,
            mainAxisSpacing: 10,
            childAspectRatio: 0.75,
            children: items.map((item) => _WaysToPlayCard(
              icon: item.$1,
              title: item.$2,
              subtitle: item.$3,
              color: item.$4,
            )).toList(),
          ),
        ),
      ],
    );
  }

  Widget _buildBottomSection() {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 16),
      child: Row(
        children: [
          // Mini Leaderboard
          Expanded(
            child: Container(
              padding: const EdgeInsets.all(12),
              decoration: BoxDecoration(
                color: AppColors.cardBackground,
                borderRadius: BorderRadius.circular(14),
                border: Border.all(color: AppColors.cardBorder),
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      const Text('LEADERBOARD', style: TextStyle(color: AppColors.textPrimary, fontSize: 11, fontWeight: FontWeight.w800)),
                      Text('View All', style: TextStyle(color: AppColors.accentGold, fontSize: 10)),
                    ],
                  ),
                  const SizedBox(height: 8),
                  _MiniLeaderRow(icon: Icons.emoji_events_rounded, iconColor: AppColors.accentGold, name: 'KingSurge', pts: '1,250,000'),
                  _MiniLeaderRow(icon: Icons.emoji_events_rounded, iconColor: AppColors.textSecondary, name: 'QuizQueen', pts: '950,300'),
                  _MiniLeaderRow(icon: Icons.emoji_events_rounded, iconColor: const Color(0xFFCD7F32), name: 'Brainiac', pts: '870,120'),
                  const Divider(color: AppColors.cardBorder, height: 12),
                  _MiniLeaderRow(icon: Icons.person_rounded, iconColor: AppColors.textMuted, name: '125  You', pts: '45,680'),
                ],
              ),
            ),
          ),
          const SizedBox(width: 12),
          // Invite & Earn
          Expanded(
            child: Container(
              padding: const EdgeInsets.all(12),
              decoration: BoxDecoration(
                color: AppColors.cardBackground,
                borderRadius: BorderRadius.circular(14),
                border: Border.all(color: AppColors.cardBorder),
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const Text('INVITE & EARN', style: TextStyle(color: AppColors.textPrimary, fontSize: 11, fontWeight: FontWeight.w800)),
                  const SizedBox(height: 6),
                  Text(
                    'Invite friends and earn',
                    style: TextStyle(color: AppColors.textSecondary, fontSize: 11),
                  ),
                  const Text(
                    '₦100',
                    style: TextStyle(color: AppColors.accentGold, fontSize: 20, fontWeight: FontWeight.w900),
                  ),
                  Text('for each friend that joins!', style: TextStyle(color: AppColors.textSecondary, fontSize: 10)),
                  const SizedBox(height: 8),
                  const Icon(Icons.person_rounded, color: AppColors.accentGold, size: 48),
                  const SizedBox(height: 8),
                  Container(
                    width: double.infinity,
                    padding: const EdgeInsets.symmetric(vertical: 8),
                    decoration: BoxDecoration(
                      color: AppColors.accentGold,
                      borderRadius: BorderRadius.circular(8),
                    ),
                    child: const Text(
                      'INVITE NOW',
                      textAlign: TextAlign.center,
                      style: TextStyle(color: Colors.black, fontWeight: FontWeight.w800, fontSize: 12),
                    ),
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
}

// ─── Helper Widgets ────────────────────────────────────────────────────────────

class _LiveGameCard extends StatelessWidget {
  final BuildContext context;
  final String title;
  final String prize;
  final String time;
  final String players;
  final String entry;
  final String description;
  final VoidCallback onJoin;

  const _LiveGameCard({
    required this.context,
    required this.title,
    required this.prize,
    required this.time,
    required this.players,
    required this.entry,
    required this.description,
    required this.onJoin,
  });

  @override
  Widget build(BuildContext _) {
    return Container(
      width: 280,
      padding: const EdgeInsets.all(14),
      decoration: BoxDecoration(
        color: AppColors.cardBackground,
        borderRadius: BorderRadius.circular(16),
        border: Border.all(color: AppColors.accentGold.withValues(alpha: 0.2)),
      ),
      child: Row(
        children: [
          // Left banner image placeholder
          Container(
            width: 90,
            decoration: BoxDecoration(
              borderRadius: BorderRadius.circular(12),
              gradient: LinearGradient(
                colors: [
                  AppColors.accentGold.withValues(alpha: 0.15),
                  const Color(0xFF0D0D0D),
                ],
                begin: Alignment.topCenter,
                end: Alignment.bottomCenter,
              ),
              border: Border.all(color: AppColors.accentGold.withValues(alpha: 0.3)),
            ),
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Container(
                  padding: const EdgeInsets.symmetric(horizontal: 6, vertical: 3),
                  decoration: BoxDecoration(color: AppColors.error, borderRadius: BorderRadius.circular(4)),
                  child: const Text('LIVE', style: TextStyle(color: Colors.white, fontSize: 10, fontWeight: FontWeight.w800)),
                ),
                const SizedBox(height: 6),
                Text(title, style: const TextStyle(color: AppColors.accentGold, fontSize: 11, fontWeight: FontWeight.w800), textAlign: TextAlign.center),
                const SizedBox(height: 4),
                const Text('WIN UP TO', style: TextStyle(color: AppColors.textMuted, fontSize: 9)),
                Text(prize, style: const TextStyle(color: AppColors.accentGold, fontSize: 12, fontWeight: FontWeight.w900), textAlign: TextAlign.center),
              ],
            ),
          ),
          const SizedBox(width: 10),
          // Right info
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              mainAxisAlignment: MainAxisAlignment.spaceEvenly,
              children: [
                Text(title, style: const TextStyle(color: AppColors.textPrimary, fontSize: 14, fontWeight: FontWeight.w800)),
                Row(
                  children: [
                    const Icon(Icons.access_time_rounded, color: AppColors.textSecondary, size: 12),
                    const SizedBox(width: 3),
                    Text(time, style: TextStyle(color: AppColors.textSecondary, fontSize: 11)),
                    const SizedBox(width: 6),
                    const Icon(Icons.group_outlined, color: AppColors.textSecondary, size: 12),
                    const SizedBox(width: 3),
                    Text(players, style: TextStyle(color: AppColors.textSecondary, fontSize: 11)),
                  ],
                ),
                Row(
                  children: [
                    Text('Entry: ', style: TextStyle(color: AppColors.textSecondary, fontSize: 11)),
                    Text(entry, style: const TextStyle(color: AppColors.success, fontSize: 11, fontWeight: FontWeight.bold)),
                  ],
                ),
                Text(description, style: TextStyle(color: AppColors.textSecondary, fontSize: 10), maxLines: 2, overflow: TextOverflow.ellipsis),
                GestureDetector(
                  onTap: onJoin,
                  child: Container(
                    padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
                    decoration: BoxDecoration(
                      color: AppColors.accentGold,
                      borderRadius: BorderRadius.circular(8),
                    ),
                    child: const Row(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        Text('JOIN GAME', style: TextStyle(color: Colors.black, fontWeight: FontWeight.w800, fontSize: 12)),
                        SizedBox(width: 4),
                        Icon(Icons.arrow_forward_rounded, color: Colors.black, size: 14),
                      ],
                    ),
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

class _WaysToPlayCard extends StatelessWidget {
  final IconData icon;
  final String title;
  final String subtitle;
  final Color color;

  const _WaysToPlayCard({
    required this.icon,
    required this.title,
    required this.subtitle,
    required this.color,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(10),
      decoration: BoxDecoration(
        color: AppColors.cardBackground,
        borderRadius: BorderRadius.circular(14),
        border: Border.all(color: AppColors.cardBorder),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Container(
            width: 36,
            height: 36,
            decoration: BoxDecoration(
              color: color.withValues(alpha: 0.15),
              borderRadius: BorderRadius.circular(10),
            ),
            child: Icon(icon, color: color, size: 20),
          ),
          const SizedBox(height: 6),
          Text(title, style: const TextStyle(color: AppColors.textPrimary, fontSize: 11, fontWeight: FontWeight.bold)),
          Text(subtitle, style: TextStyle(color: AppColors.textMuted, fontSize: 9), maxLines: 2),
          const Spacer(),
          Container(
            width: 24,
            height: 24,
            decoration: BoxDecoration(
              color: color.withValues(alpha: 0.15),
              shape: BoxShape.circle,
            ),
            child: Icon(Icons.arrow_forward_rounded, color: color, size: 12),
          ),
        ],
      ),
    );
  }
}

class _MiniLeaderRow extends StatelessWidget {
  final IconData icon;
  final Color iconColor;
  final String name;
  final String pts;

  const _MiniLeaderRow({required this.icon, required this.iconColor, required this.name, required this.pts});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 6),
      child: Row(
        children: [
          Icon(icon, color: iconColor, size: 14),
          const SizedBox(width: 6),
          Expanded(
            child: Text(name, style: const TextStyle(color: AppColors.textPrimary, fontSize: 10, fontWeight: FontWeight.w600), overflow: TextOverflow.ellipsis),
          ),
          Text('$pts pts', style: const TextStyle(color: AppColors.accentGold, fontSize: 9, fontWeight: FontWeight.bold)),
        ],
      ),
    );
  }
}
