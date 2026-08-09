import 'dart:async';
import 'dart:math' as math;
import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import '../../../const/app_colors.dart';
import '../../../common/widgets/nm_button.dart';

class GameDetailsScreen extends StatefulWidget {
  final String gameId;

  const GameDetailsScreen({super.key, required this.gameId});

  @override
  State<GameDetailsScreen> createState() => _GameDetailsScreenState();
}

class _GameDetailsScreenState extends State<GameDetailsScreen> {
  int _secondsLeft = 5 * 60 + 23; // 5:23
  late Timer _timer;

  @override
  void initState() {
    super.initState();
    _timer = Timer.periodic(const Duration(seconds: 1), (_) {
      if (_secondsLeft > 0 && mounted) {
        setState(() => _secondsLeft--);
      }
    });
  }

  @override
  void dispose() {
    _timer.cancel();
    super.dispose();
  }

  String get _formattedTime {
    final m = _secondsLeft ~/ 60;
    final s = _secondsLeft % 60;
    return '${m.toString().padLeft(2, '0')}:${s.toString().padLeft(2, '0')}';
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.background,
      body: SafeArea(
        child: SingleChildScrollView(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              _buildHeader(context),
              _buildHeroCard(),
              const SizedBox(height: 16),
              _buildCountdown(),
              const SizedBox(height: 16),
              _buildPlayers(),
              const SizedBox(height: 16),
              _buildPrizeBreakdown(),
              const SizedBox(height: 16),
              _buildGameInfo(),
              const SizedBox(height: 16),
              Padding(
                padding: const EdgeInsets.symmetric(horizontal: 16),
                child: NMButton(
                  text: "I'M READY",
                  onPressed: () => context.push('/live-game', extra: widget.gameId),
                ),
              ),
              const SizedBox(height: 12),
              Padding(
                padding: const EdgeInsets.symmetric(horizontal: 16),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    const Icon(Icons.shield_outlined, color: AppColors.textMuted, size: 14),
                    const SizedBox(width: 4),
                    Text(
                      'Fair Play: We use advanced systems to ensure a fair gaming experience.',
                      style: TextStyle(color: AppColors.textMuted, fontSize: 11),
                    ),
                  ],
                ),
              ),
              const SizedBox(height: 24),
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
            onTap: () => context.pop(),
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
                Text(
                  'NIGHT MILLIONAIRE',
                  style: TextStyle(color: AppColors.textPrimary, fontSize: 16, fontWeight: FontWeight.w900),
                ),
                Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Icon(Icons.circle, color: AppColors.success, size: 8),
                    SizedBox(width: 4),
                    Text(
                      'LIVE GAME',
                      style: TextStyle(color: AppColors.success, fontSize: 12, fontWeight: FontWeight.w600),
                    ),
                  ],
                ),
              ],
            ),
          ),
          Container(
            padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
            decoration: BoxDecoration(
              color: AppColors.cardBackground,
              borderRadius: BorderRadius.circular(20),
              border: Border.all(color: AppColors.cardBorder),
            ),
            child: const Row(
              children: [
                Icon(Icons.help_outline_rounded, color: AppColors.textSecondary, size: 16),
                SizedBox(width: 4),
                Text('How to Play', style: TextStyle(color: AppColors.textSecondary, fontSize: 12)),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildHeroCard() {
    return Padding(
      padding: const EdgeInsets.fromLTRB(16, 16, 16, 0),
      child: Container(
        height: 140,
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(16),
          gradient: LinearGradient(
            colors: [
              const Color(0xFF0D0800),
              AppColors.accentGold.withValues(alpha: 0.1),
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
                  children: [
                    Container(
                      padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 3),
                      decoration: BoxDecoration(color: AppColors.error, borderRadius: BorderRadius.circular(6)),
                      child: const Text('LIVE', style: TextStyle(color: Colors.white, fontSize: 11, fontWeight: FontWeight.w800)),
                    ),
                    const SizedBox(height: 6),
                    const Text(
                      'Night Millionaire',
                      style: TextStyle(color: AppColors.textPrimary, fontSize: 20, fontWeight: FontWeight.w800),
                    ),
                    const Text('Win up to', style: TextStyle(color: AppColors.textSecondary, fontSize: 12)),
                    const Text(
                      '₦1,000,000',
                      style: TextStyle(color: AppColors.accentGold, fontSize: 22, fontWeight: FontWeight.w900),
                    ),
                    const SizedBox(height: 8),
                    Wrap(
                      spacing: 8,
                      children: [
                        _InfoPill(icon: Icons.calendar_today_outlined, text: 'Today'),
                        _InfoPill(icon: Icons.access_time_rounded, text: '8:00 PM'),
                        _InfoPill(icon: Icons.group_outlined, text: '12,458+ Players'),
                      ],
                    ),
                  ],
                ),
              ),
            ),
            const Padding(
              padding: EdgeInsets.all(16),
              child: Icon(Icons.emoji_events_rounded, color: AppColors.accentGold, size: 80),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildCountdown() {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 16),
      child: Container(
        padding: const EdgeInsets.symmetric(vertical: 24),
        decoration: BoxDecoration(
          color: AppColors.cardBackground,
          borderRadius: BorderRadius.circular(16),
          border: Border.all(color: AppColors.cardBorder),
        ),
        child: Column(
          children: [
            Text(
              'Game starts in',
              style: TextStyle(color: AppColors.textSecondary, fontSize: 14),
            ),
            const SizedBox(height: 20),
            Stack(
              alignment: Alignment.center,
              children: [
                SizedBox(
                  width: 120,
                  height: 120,
                  child: CustomPaint(
                    painter: _CountdownRingPainter(
                      progress: _secondsLeft / (5 * 60 + 23),
                    ),
                  ),
                ),
                Text(
                  _formattedTime,
                  style: const TextStyle(
                    color: AppColors.textPrimary,
                    fontSize: 32,
                    fontWeight: FontWeight.w900,
                    letterSpacing: 2,
                  ),
                ),
              ],
            ),
            const SizedBox(height: 8),
            Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Text('Minutes', style: TextStyle(color: AppColors.textMuted, fontSize: 12)),
                const SizedBox(width: 32),
                Text('Seconds', style: TextStyle(color: AppColors.textMuted, fontSize: 12)),
              ],
            ),
            const SizedBox(height: 16),
            Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                const Icon(Icons.notifications_outlined, color: AppColors.textSecondary, size: 16),
                const SizedBox(width: 6),
                Text(
                  "We'll notify you when the game starts",
                  style: TextStyle(color: AppColors.textSecondary, fontSize: 13),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildPlayers() {
    final players = ['Umar', 'Tosin', 'Amaka', 'David', 'Blessing', 'Emeka'];
    final levels = ['12', '15', '10', '8', '7', '9'];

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
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                const Text('PLAYERS IN THIS GAME', style: TextStyle(color: AppColors.textPrimary, fontSize: 13, fontWeight: FontWeight.w800)),
                Text('View All >', style: TextStyle(color: AppColors.accentGold, fontSize: 12)),
              ],
            ),
            const SizedBox(height: 12),
            SingleChildScrollView(
              scrollDirection: Axis.horizontal,
              child: Row(
                children: List.generate(players.length, (i) {
                  final isYou = i == 0;
                  return Padding(
                    padding: const EdgeInsets.only(right: 16),
                    child: Column(
                      children: [
                        Stack(
                          children: [
                            Container(
                              width: 60,
                              height: 60,
                              decoration: BoxDecoration(
                                shape: BoxShape.circle,
                                color: AppColors.cardBackgroundLight,
                                border: Border.all(
                                  color: isYou ? AppColors.accentGold : AppColors.cardBorder,
                                  width: 2,
                                ),
                              ),
                              child: const Icon(Icons.person_rounded, color: AppColors.textSecondary, size: 34),
                            ),
                            if (isYou)
                              Positioned(
                                top: 0,
                                left: 0,
                                child: Container(
                                  padding: const EdgeInsets.symmetric(horizontal: 4, vertical: 2),
                                  decoration: BoxDecoration(
                                    color: AppColors.accentGold,
                                    borderRadius: BorderRadius.circular(6),
                                  ),
                                  child: const Text('You', style: TextStyle(color: Colors.black, fontSize: 9, fontWeight: FontWeight.bold)),
                                ),
                              ),
                          ],
                        ),
                        const SizedBox(height: 4),
                        Text(players[i], style: const TextStyle(color: AppColors.textPrimary, fontSize: 11, fontWeight: FontWeight.w600)),
                        Text('Level ${levels[i]}', style: TextStyle(color: AppColors.accentGold, fontSize: 10)),
                      ],
                    ),
                  );
                }),
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildPrizeBreakdown() {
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
            Column(
              children: [
                const Icon(Icons.emoji_events_rounded, color: AppColors.accentGold, size: 48),
                const Text('Grand Prize', style: TextStyle(color: AppColors.textSecondary, fontSize: 12)),
                const Text('₦1,000,000', style: TextStyle(color: AppColors.accentGold, fontSize: 16, fontWeight: FontWeight.w900)),
              ],
            ),
            Container(width: 1, height: 100, color: AppColors.divider, margin: const EdgeInsets.symmetric(horizontal: 16)),
            Expanded(
              child: Column(
                children: [
                  _PrizeRow(rank: '1', color: AppColors.accentGold, prize: '₦1,000,000'),
                  _PrizeRow(rank: '2', color: AppColors.textSecondary, prize: '₦500,000'),
                  _PrizeRow(rank: '3', color: const Color(0xFFCD7F32), prize: '₦250,000'),
                  _PrizeRow(rank: 'Top 10', color: AppColors.textMuted, prize: '₦20,000'),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildGameInfo() {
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
          mainAxisAlignment: MainAxisAlignment.spaceAround,
          children: [
            Column(
              children: [
                const Icon(Icons.confirmation_number_outlined, color: AppColors.success, size: 24),
                const SizedBox(height: 4),
                Text('Entry Fee', style: TextStyle(color: AppColors.textSecondary, fontSize: 11)),
                const Text('FREE', style: TextStyle(color: AppColors.success, fontSize: 14, fontWeight: FontWeight.w800)),
              ],
            ),
            Container(width: 1, height: 50, color: AppColors.divider),
            Column(
              children: [
                const Icon(Icons.group_outlined, color: AppColors.textSecondary, size: 24),
                const SizedBox(height: 4),
                Text('Players', style: TextStyle(color: AppColors.textSecondary, fontSize: 11)),
                const Text('12,458+', style: TextStyle(color: AppColors.textPrimary, fontSize: 14, fontWeight: FontWeight.w700)),
              ],
            ),
            Container(width: 1, height: 50, color: AppColors.divider),
            Column(
              children: [
                const Icon(Icons.check_circle_outline_rounded, color: AppColors.success, size: 24),
                const SizedBox(height: 4),
                Text('Type', style: TextStyle(color: AppColors.textSecondary, fontSize: 11)),
                const Text('Single Player', style: TextStyle(color: AppColors.textPrimary, fontSize: 12, fontWeight: FontWeight.w700)),
              ],
            ),
          ],
        ),
      ),
    );
  }
}

// ─── Helper Widgets ────────────────────────────────────────────────────────────

class _InfoPill extends StatelessWidget {
  final IconData icon;
  final String text;
  const _InfoPill({required this.icon, required this.text});

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisSize: MainAxisSize.min,
      children: [
        Icon(icon, color: AppColors.textSecondary, size: 11),
        const SizedBox(width: 3),
        Text(text, style: const TextStyle(color: AppColors.textSecondary, fontSize: 11)),
      ],
    );
  }
}

class _PrizeRow extends StatelessWidget {
  final String rank;
  final Color color;
  final String prize;
  const _PrizeRow({required this.rank, required this.color, required this.prize});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 6),
      child: Row(
        children: [
          Container(
            width: 24,
            height: 24,
            decoration: BoxDecoration(shape: BoxShape.circle, color: color.withValues(alpha: 0.15)),
            child: Center(child: Text(rank.length == 1 ? rank : '·', style: TextStyle(color: color, fontSize: 12, fontWeight: FontWeight.bold))),
          ),
          const SizedBox(width: 8),
          if (rank.length > 1) Text(rank, style: TextStyle(color: AppColors.textMuted, fontSize: 11)),
          const Spacer(),
          Text(prize, style: TextStyle(color: AppColors.textPrimary, fontSize: 13, fontWeight: FontWeight.bold)),
        ],
      ),
    );
  }
}

class _CountdownRingPainter extends CustomPainter {
  final double progress;
  _CountdownRingPainter({required this.progress});

  @override
  void paint(Canvas canvas, Size size) {
    final center = Offset(size.width / 2, size.height / 2);
    final radius = size.width / 2 - 4;

    // Track
    final trackPaint = Paint()
      ..color = AppColors.cardBorder
      ..strokeWidth = 4
      ..style = PaintingStyle.stroke;
    canvas.drawCircle(center, radius, trackPaint);

    // Dots
    final dotPaint = Paint()..color = AppColors.accentGold;
    const dotCount = 30;
    for (int i = 0; i < dotCount; i++) {
      final angle = -math.pi / 2 + (i / dotCount) * 2 * math.pi;
      final x = center.dx + radius * math.cos(angle);
      final y = center.dy + radius * math.sin(angle);
      dotPaint.color = i / dotCount <= (1 - progress)
          ? AppColors.accentGold
          : AppColors.cardBorder;
      canvas.drawCircle(Offset(x, y), 2, dotPaint);
    }
  }

  @override
  bool shouldRepaint(_CountdownRingPainter old) => old.progress != progress;
}
