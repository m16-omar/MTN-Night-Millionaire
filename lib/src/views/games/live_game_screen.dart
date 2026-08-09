import 'dart:async';
import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import '../../../const/app_colors.dart';

class LiveGameScreen extends StatefulWidget {
  final String gameId;

  const LiveGameScreen({super.key, required this.gameId});

  @override
  State<LiveGameScreen> createState() => _LiveGameScreenState();
}

class _LiveGameScreenState extends State<LiveGameScreen>
    with TickerProviderStateMixin {
  int _selectedOption = -1;
  int _timeLeft = 20;
  int _currentQuestion = 6;
  int _totalQuestions = 15;
  int _streak = 3;
  late Timer _timer;
  late AnimationController _timerRingController;
  bool _chatExpanded = false;

  final List<Map<String, dynamic>> _options = [
    {'letter': 'A', 'text': 'Nigeria'},
    {'letter': 'B', 'text': 'South Africa'},
    {'letter': 'C', 'text': 'Egypt'},
    {'letter': 'D', 'text': 'Kenya'},
  ];

  @override
  void initState() {
    super.initState();
    _timerRingController = AnimationController(
      vsync: this,
      duration: const Duration(seconds: 20),
    )..forward();

    _timer = Timer.periodic(const Duration(seconds: 1), (_) {
      if (_timeLeft > 0 && mounted) {
        setState(() => _timeLeft--);
      }
    });
  }

  @override
  void dispose() {
    _timer.cancel();
    _timerRingController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.background,
      body: SafeArea(
        child: Column(
          children: [
            _buildHeader(context),
            _buildPlayerStatusCard(),
            _buildQuestionProgress(),
            const SizedBox(height: 8),
            _buildTimerRow(),
            const SizedBox(height: 8),
            Expanded(
              child: SingleChildScrollView(
                child: Column(
                  children: [
                    _buildQuestionCard(),
                    const SizedBox(height: 12),
                    _buildLifelines(),
                    const SizedBox(height: 12),
                    _buildLiveLeaderboard(),
                    const SizedBox(height: 12),
                    _buildLiveChat(context),
                    const SizedBox(height: 80),
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
      bottomNavigationBar: _buildBottomBar(context),
    );
  }

  Widget _buildHeader(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.fromLTRB(16, 12, 16, 0),
      child: Row(
        children: [
          GestureDetector(
            onTap: () => _showLeaveDialog(context),
            child: Container(
              width: 36,
              height: 36,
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
                    Text('LIVE GAME', style: TextStyle(color: AppColors.success, fontSize: 11, fontWeight: FontWeight.w600)),
                  ],
                ),
              ],
            ),
          ),
          Container(
            padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 6),
            decoration: BoxDecoration(
              color: AppColors.cardBackground,
              borderRadius: BorderRadius.circular(20),
              border: Border.all(color: AppColors.cardBorder),
            ),
            child: Row(
              children: [
                const Icon(Icons.group_outlined, color: AppColors.textSecondary, size: 14),
                const SizedBox(width: 4),
                const Text('12,458+', style: TextStyle(color: AppColors.textPrimary, fontSize: 12, fontWeight: FontWeight.w600)),
              ],
            ),
          ),
          const SizedBox(width: 8),
          const Icon(Icons.more_vert_rounded, color: AppColors.textSecondary),
        ],
      ),
    );
  }

  Widget _buildPlayerStatusCard() {
    return Padding(
      padding: const EdgeInsets.fromLTRB(16, 10, 16, 0),
      child: Container(
        padding: const EdgeInsets.all(12),
        decoration: BoxDecoration(
          color: AppColors.cardBackground,
          borderRadius: BorderRadius.circular(14),
          border: Border.all(color: AppColors.cardBorder),
        ),
        child: Column(
          children: [
            Row(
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
                Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    const Text('Umar', style: TextStyle(color: AppColors.textPrimary, fontSize: 14, fontWeight: FontWeight.bold)),
                    const Text('Level 12', style: TextStyle(color: AppColors.accentGold, fontSize: 12)),
                  ],
                ),
                const Spacer(),
                Column(
                  crossAxisAlignment: CrossAxisAlignment.center,
                  children: [
                    Text('YOUR PRIZE', style: TextStyle(color: AppColors.textMuted, fontSize: 10)),
                    const Text('₦250,000', style: TextStyle(color: AppColors.accentGold, fontSize: 18, fontWeight: FontWeight.w900)),
                  ],
                ),
                const SizedBox(width: 12),
                Column(
                  crossAxisAlignment: CrossAxisAlignment.center,
                  children: [
                    Text('QUESTION', style: TextStyle(color: AppColors.textMuted, fontSize: 10)),
                    Text(
                      '$_currentQuestion / $_totalQuestions',
                      style: const TextStyle(color: AppColors.textPrimary, fontSize: 18, fontWeight: FontWeight.w900),
                    ),
                  ],
                ),
                const SizedBox(width: 8),
                const Icon(Icons.menu_rounded, color: AppColors.textSecondary, size: 22),
              ],
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildQuestionProgress() {
    return Padding(
      padding: const EdgeInsets.fromLTRB(16, 10, 16, 0),
      child: Row(
        children: List.generate(_totalQuestions, (i) {
          Color color;
          if (i < _currentQuestion - 1) {
            color = AppColors.accentGold;
          } else if (i == _currentQuestion - 1) {
            color = AppColors.accentGold;
          } else {
            color = AppColors.cardBorder;
          }
          return Expanded(
            child: Container(
              margin: const EdgeInsets.symmetric(horizontal: 1.5),
              height: 5,
              decoration: BoxDecoration(
                color: color,
                borderRadius: BorderRadius.circular(3),
              ),
            ),
          );
        }),
      ),
    );
  }

  Widget _buildTimerRow() {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 16),
      child: Row(
        children: [
          // Timer
          Container(
            padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 6),
            decoration: BoxDecoration(
              color: AppColors.cardBackground,
              borderRadius: BorderRadius.circular(12),
              border: Border.all(color: _timeLeft <= 5 ? AppColors.error : AppColors.accentGold, width: 1.5),
            ),
            child: Row(
              children: [
                Icon(
                  Icons.timer_outlined,
                  color: _timeLeft <= 5 ? AppColors.error : AppColors.accentGold,
                  size: 18,
                ),
                const SizedBox(width: 4),
                Text(
                  '$_timeLeft',
                  style: TextStyle(
                    color: _timeLeft <= 5 ? AppColors.error : AppColors.textPrimary,
                    fontSize: 20,
                    fontWeight: FontWeight.w900,
                  ),
                ),
              ],
            ),
          ),
          const SizedBox(width: 6),
          Text('SECONDS', style: TextStyle(color: AppColors.textMuted, fontSize: 10)),
          const Spacer(),
          Container(
            padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 6),
            decoration: BoxDecoration(
              color: AppColors.success.withValues(alpha: 0.1),
              borderRadius: BorderRadius.circular(20),
              border: Border.all(color: AppColors.success.withValues(alpha: 0.3)),
            ),
            child: const Text('3,000 pts', style: TextStyle(color: AppColors.success, fontWeight: FontWeight.bold, fontSize: 13)),
          ),
          const Spacer(),
          Column(
            crossAxisAlignment: CrossAxisAlignment.end,
            children: [
              Text('STREAK', style: TextStyle(color: AppColors.textMuted, fontSize: 10)),
              Row(
                children: [
                  const Text('🔥', style: TextStyle(fontSize: 16)),
                  Text(' $_streak', style: const TextStyle(color: AppColors.textPrimary, fontSize: 20, fontWeight: FontWeight.w900)),
                ],
              ),
            ],
          ),
        ],
      ),
    );
  }

  Widget _buildQuestionCard() {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 16),
      child: Container(
        width: double.infinity,
        padding: const EdgeInsets.all(24),
        decoration: BoxDecoration(
          color: AppColors.cardBackground,
          borderRadius: BorderRadius.circular(20),
          border: Border.all(color: AppColors.accentGold.withValues(alpha: 0.2)),
        ),
        child: Column(
          children: [
            const Text(
              'Which of these countries is\nknown as the Giant of Africa?',
              textAlign: TextAlign.center,
              style: TextStyle(
                color: AppColors.textPrimary,
                fontSize: 20,
                fontWeight: FontWeight.w700,
                height: 1.4,
              ),
            ),
            const SizedBox(height: 20),
            ..._options.asMap().entries.map((entry) {
              final i = entry.key;
              final option = entry.value;
              final isSelected = _selectedOption == i;
              return GestureDetector(
                onTap: () => setState(() => _selectedOption = i),
                child: AnimatedContainer(
                  duration: const Duration(milliseconds: 200),
                  margin: const EdgeInsets.only(bottom: 10),
                  padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 14),
                  decoration: BoxDecoration(
                    color: isSelected
                        ? AppColors.accentGold.withValues(alpha: 0.15)
                        : AppColors.backgroundCard,
                    borderRadius: BorderRadius.circular(14),
                    border: Border.all(
                      color: isSelected ? AppColors.accentGold : AppColors.cardBorder,
                      width: isSelected ? 2 : 1,
                    ),
                  ),
                  child: Row(
                    children: [
                      Container(
                        width: 32,
                        height: 32,
                        decoration: BoxDecoration(
                          shape: BoxShape.circle,
                          color: isSelected ? AppColors.accentGold : AppColors.cardBackgroundLight,
                        ),
                        child: Center(
                          child: Text(
                            option['letter'],
                            style: TextStyle(
                              color: isSelected ? Colors.black : AppColors.textSecondary,
                              fontWeight: FontWeight.bold,
                              fontSize: 14,
                            ),
                          ),
                        ),
                      ),
                      const SizedBox(width: 14),
                      Expanded(
                        child: Text(
                          option['text'],
                          style: TextStyle(
                            color: isSelected ? AppColors.textPrimary : AppColors.textPrimary,
                            fontSize: 16,
                            fontWeight: isSelected ? FontWeight.w600 : FontWeight.normal,
                          ),
                        ),
                      ),
                      if (isSelected)
                        Container(
                          width: 24,
                          height: 24,
                          decoration: const BoxDecoration(
                            shape: BoxShape.circle,
                            color: AppColors.accentGold,
                          ),
                          child: const Icon(Icons.check_rounded, color: Colors.black, size: 14),
                        ),
                    ],
                  ),
                ),
              );
            }),
          ],
        ),
      ),
    );
  }

  Widget _buildLifelines() {
    final lifelines = [
      {'icon': Icons.flip_rounded, 'label': '50:50', 'color': AppColors.success, 'count': 2},
      {'icon': Icons.fast_forward_rounded, 'label': 'Skip Question', 'color': AppColors.purple, 'count': 1},
      {'icon': Icons.timer_rounded, 'label': 'Extra Time', 'color': AppColors.info, 'count': 1},
      {'icon': Icons.groups_rounded, 'label': 'Ask the\nAudience', 'color': const Color(0xFF8B4513), 'count': 2},
    ];

    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 16),
      child: Row(
        children: lifelines.map((l) {
          final color = l['color'] as Color;
          final count = l['count'] as int;
          return Expanded(
            child: Padding(
              padding: const EdgeInsets.symmetric(horizontal: 4),
              child: Stack(
                alignment: Alignment.topRight,
                children: [
                  Container(
                    padding: const EdgeInsets.symmetric(vertical: 12, horizontal: 6),
                    decoration: BoxDecoration(
                      color: AppColors.cardBackground,
                      borderRadius: BorderRadius.circular(14),
                      border: Border.all(color: AppColors.cardBorder),
                    ),
                    child: Column(
                      children: [
                        Container(
                          width: 44,
                          height: 44,
                          decoration: BoxDecoration(
                            shape: BoxShape.circle,
                            color: color.withValues(alpha: 0.15),
                            border: Border.all(color: color.withValues(alpha: 0.4)),
                          ),
                          child: Icon(l['icon'] as IconData, color: color, size: 22),
                        ),
                        const SizedBox(height: 4),
                        Text(
                          l['label'] as String,
                          style: const TextStyle(color: AppColors.textSecondary, fontSize: 9),
                          textAlign: TextAlign.center,
                        ),
                      ],
                    ),
                  ),
                  // Count badge
                  Positioned(
                    top: -2,
                    right: -2,
                    child: Container(
                      width: 18,
                      height: 18,
                      decoration: BoxDecoration(
                        shape: BoxShape.circle,
                        color: AppColors.accentGold,
                      ),
                      child: Center(
                        child: Text('$count', style: const TextStyle(color: Colors.black, fontSize: 10, fontWeight: FontWeight.bold)),
                      ),
                    ),
                  ),
                ],
              ),
            ),
          );
        }).toList(),
      ),
    );
  }

  Widget _buildLiveLeaderboard() {
    final players = [
      {'name': 'Tosin', 'pts': '350,000', 'rank': 1, 'isYou': false},
      {'name': 'Amaka', 'pts': '280,000', 'rank': 2, 'isYou': false},
      {'name': 'YOU', 'pts': '250,000', 'rank': 3, 'isYou': true},
      {'name': 'David', 'pts': '230,000', 'rank': 4, 'isYou': false},
      {'name': 'Blessing', 'pts': '210,000', 'rank': 5, 'isYou': false},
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
                const Text('LIVE LEADERBOARD', style: TextStyle(color: AppColors.textPrimary, fontSize: 12, fontWeight: FontWeight.w800)),
                Text('View Full >', style: TextStyle(color: AppColors.accentGold, fontSize: 11)),
              ],
            ),
            const SizedBox(height: 12),
            SingleChildScrollView(
              scrollDirection: Axis.horizontal,
              child: Row(
                children: players.map((p) {
                  final isYou = p['isYou'] as bool;
                  final rank = p['rank'] as int;
                  return Padding(
                    padding: const EdgeInsets.only(right: 16),
                    child: Column(
                      children: [
                        Stack(
                          alignment: Alignment.topCenter,
                          children: [
                            Container(
                              margin: const EdgeInsets.only(top: 8),
                              child: Container(
                                width: 60,
                                height: 60,
                                decoration: BoxDecoration(
                                  shape: BoxShape.circle,
                                  color: isYou ? AppColors.accentGoldMuted : AppColors.cardBackgroundLight,
                                  border: Border.all(
                                    color: isYou ? AppColors.accentGold : AppColors.cardBorder,
                                    width: 2,
                                  ),
                                ),
                                child: const Icon(Icons.person_rounded, color: AppColors.textSecondary, size: 34),
                              ),
                            ),
                            Container(
                              width: 24,
                              height: 24,
                              decoration: BoxDecoration(
                                shape: BoxShape.circle,
                                color: _rankColor(rank),
                              ),
                              child: Center(
                                child: Text(
                                  '$rank',
                                  style: const TextStyle(color: Colors.white, fontSize: 11, fontWeight: FontWeight.bold),
                                ),
                              ),
                            ),
                            if (isYou)
                              Positioned(
                                bottom: 0,
                                child: Container(
                                  padding: const EdgeInsets.symmetric(horizontal: 6, vertical: 2),
                                  decoration: BoxDecoration(
                                    color: AppColors.accentGold,
                                    borderRadius: BorderRadius.circular(6),
                                  ),
                                  child: const Text('YOU', style: TextStyle(color: Colors.black, fontSize: 9, fontWeight: FontWeight.bold)),
                                ),
                              ),
                          ],
                        ),
                        const SizedBox(height: 4),
                        Text(
                          p['name'] as String,
                          style: TextStyle(
                            color: isYou ? AppColors.accentGold : AppColors.textPrimary,
                            fontSize: 11,
                            fontWeight: FontWeight.w600,
                          ),
                        ),
                        Text('${p['pts']} pts', style: const TextStyle(color: AppColors.accentGold, fontSize: 10)),
                      ],
                    ),
                  );
                }).toList(),
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildLiveChat(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 16),
      child: Container(
        padding: const EdgeInsets.all(12),
        decoration: BoxDecoration(
          color: AppColors.cardBackground,
          borderRadius: BorderRadius.circular(16),
          border: Border.all(color: AppColors.cardBorder),
        ),
        child: Column(
          children: [
            Row(
              children: [
                Container(
                  width: 32,
                  height: 32,
                  decoration: BoxDecoration(
                    borderRadius: BorderRadius.circular(8),
                    color: AppColors.purple.withValues(alpha: 0.2),
                  ),
                  child: Icon(Icons.chat_bubble_outline_rounded, color: AppColors.purple, size: 18),
                ),
                const SizedBox(width: 10),
                const Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text('LIVE CHAT', style: TextStyle(color: AppColors.textPrimary, fontSize: 12, fontWeight: FontWeight.w700)),
                    ],
                  ),
                ),
                Row(
                  children: [
                    const Icon(Icons.group_outlined, color: AppColors.textMuted, size: 14),
                    const SizedBox(width: 3),
                    const Text('2.4K', style: TextStyle(color: AppColors.textMuted, fontSize: 12)),
                    const SizedBox(width: 6),
                    GestureDetector(
                      onTap: () => setState(() => _chatExpanded = !_chatExpanded),
                      child: Icon(
                        _chatExpanded ? Icons.keyboard_arrow_up_rounded : Icons.keyboard_arrow_down_rounded,
                        color: AppColors.textSecondary,
                      ),
                    ),
                  ],
                ),
              ],
            ),
            if (_chatExpanded) ...[
              const SizedBox(height: 10),
              const Text('Amaka: I was sure about that 😎', style: TextStyle(color: AppColors.textSecondary, fontSize: 12)),
              const SizedBox(height: 4),
              const Text('David: Easy one!', style: TextStyle(color: AppColors.textSecondary, fontSize: 12)),
              const SizedBox(height: 4),
              const Text('Tosin: Let\'s gooo! 🔥', style: TextStyle(color: AppColors.textSecondary, fontSize: 12)),
              const SizedBox(height: 10),
              Row(
                children: [
                  Expanded(
                    child: Container(
                      height: 36,
                      decoration: BoxDecoration(
                        color: AppColors.backgroundCard,
                        borderRadius: BorderRadius.circular(20),
                        border: Border.all(color: AppColors.cardBorder),
                      ),
                      child: Padding(
                        padding: const EdgeInsets.symmetric(horizontal: 12),
                        child: Text('Type a message...', style: TextStyle(color: AppColors.textMuted, fontSize: 12)),
                      ),
                    ),
                  ),
                  const SizedBox(width: 8),
                  const Icon(Icons.send_rounded, color: AppColors.textSecondary),
                ],
              ),
            ] else ...[
              const SizedBox(height: 4),
              Row(
                children: [
                  Text('Amaka: This question is tricky! 🤔', style: TextStyle(color: AppColors.textSecondary, fontSize: 12)),
                ],
              ),
            ],
          ],
        ),
      ),
    );
  }

  Widget _buildBottomBar(BuildContext context) {
    return Container(
      padding: const EdgeInsets.fromLTRB(16, 10, 16, 24),
      decoration: const BoxDecoration(
        color: AppColors.background,
        border: Border(top: BorderSide(color: AppColors.divider, width: 0.5)),
      ),
      child: Row(
        children: [
          Expanded(
            child: GestureDetector(
              onTap: () => _showLeaveDialog(context),
              child: Container(
                height: 50,
                decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(12),
                  border: Border.all(color: AppColors.error.withValues(alpha: 0.5)),
                ),
                child: const Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Icon(Icons.exit_to_app_rounded, color: AppColors.error, size: 18),
                    SizedBox(width: 6),
                    Text('LEAVE GAME', style: TextStyle(color: AppColors.error, fontWeight: FontWeight.w700, fontSize: 13)),
                  ],
                ),
              ),
            ),
          ),
          const SizedBox(width: 12),
          Expanded(
            flex: 2,
            child: GestureDetector(
              onTap: _selectedOption >= 0
                  ? () => context.push('/game-results', extra: widget.gameId)
                  : null,
              child: Container(
                height: 50,
                decoration: BoxDecoration(
                  gradient: _selectedOption >= 0
                      ? const LinearGradient(colors: [Color(0xFFFFCC44), Color(0xFFFFB800)])
                      : const LinearGradient(colors: [AppColors.cardBackground, AppColors.cardBackground]),
                  borderRadius: BorderRadius.circular(12),
                ),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Text(
                      'NEXT QUESTION',
                      style: TextStyle(
                        color: _selectedOption >= 0 ? Colors.black : AppColors.textMuted,
                        fontWeight: FontWeight.w800,
                        fontSize: 14,
                      ),
                    ),
                    const SizedBox(width: 6),
                    Icon(Icons.arrow_forward_rounded, color: _selectedOption >= 0 ? Colors.black : AppColors.textMuted, size: 18),
                  ],
                ),
              ),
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

  void _showLeaveDialog(BuildContext context) {
    showDialog(
      context: context,
      builder: (_) => AlertDialog(
        backgroundColor: AppColors.cardBackground,
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
        title: const Text('Leave Game?', style: TextStyle(color: AppColors.textPrimary, fontWeight: FontWeight.bold)),
        content: const Text(
          'Are you sure you want to leave? You will lose your current progress.',
          style: TextStyle(color: AppColors.textSecondary),
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.of(context).pop(),
            child: const Text('Stay', style: TextStyle(color: AppColors.accentGold)),
          ),
          TextButton(
            onPressed: () {
              Navigator.of(context).pop();
              context.go('/home');
            },
            child: const Text('Leave', style: TextStyle(color: AppColors.error)),
          ),
        ],
      ),
    );
  }
}
