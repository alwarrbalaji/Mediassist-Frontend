import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../providers/auth_provider.dart';
import '../providers/history_provider.dart';
import '../theme/app_theme.dart';
import '../widgets/urgency_badge.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addPostFrameCallback((_) {
      final token = context.read<AuthProvider>().token ?? '';
      context.read<HistoryProvider>().loadHistory(token);
    });
  }

  @override
  Widget build(BuildContext context) {
    final auth = context.watch<AuthProvider>();
    final history = context.watch<HistoryProvider>();
    final name = auth.userName?.split(' ').first ?? 'User';

    return Scaffold(
      backgroundColor: AppTheme.darkBg,
      body: SafeArea(
        child: CustomScrollView(
          slivers: [
            SliverToBoxAdapter(child: _buildHeader(name)),
            SliverToBoxAdapter(child: _buildStatsRow(history)),
            SliverToBoxAdapter(child: _buildCheckNowCard(context)),
            SliverToBoxAdapter(child: _buildQuickActions()),
            SliverToBoxAdapter(child: _buildRecentLabel()),
            if (history.isLoading)
              const SliverToBoxAdapter(
                  child: Padding(
                padding: EdgeInsets.all(40),
                child: Center(
                    child: CircularProgressIndicator(color: AppTheme.accent)),
              ))
            else if (history.history.isEmpty)
              SliverToBoxAdapter(child: _buildEmptyHistory())
            else
              SliverList(
                delegate: SliverChildBuilderDelegate(
                  (ctx, i) => _buildHistoryTile(history.history[i]),
                  childCount: history.history.take(5).length,
                ),
              ),
            const SliverToBoxAdapter(child: SizedBox(height: 24)),
          ],
        ),
      ),
    );
  }

  Widget _buildHeader(String name) {
    return Padding(
      padding: const EdgeInsets.fromLTRB(24, 24, 24, 0),
      child: Row(
        children: [
          Expanded(
            child:
                Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
              Text('Hello, $name 👋',
                  style: const TextStyle(
                      fontSize: 22,
                      fontWeight: FontWeight.w700,
                      color: AppTheme.white)),
              const SizedBox(height: 4),
              Text('How are you feeling today?',
                  style: TextStyle(fontSize: 13, color: AppTheme.textSecond)),
            ]),
          ),
          Container(
            width: 44,
            height: 44,
            decoration: BoxDecoration(
              color: AppTheme.accent,
              borderRadius: BorderRadius.circular(13),
            ),
            child: const Icon(Icons.notifications_none_rounded,
                color: AppTheme.textDark, size: 22),
          ),
        ],
      ),
    );
  }

  Widget _buildStatsRow(HistoryProvider history) {
    final total = history.history.length;
    final high = history.history.where((h) => h.urgencyLevel == 'HIGH').length;
    final recent = history.history.isNotEmpty
        ? history.history.first.timestamp.substring(0, 10)
        : '--';

    return Padding(
      padding: const EdgeInsets.fromLTRB(24, 24, 24, 0),
      child: Row(
        children: [
          _statCard('Total Checks', '$total', Icons.bar_chart_rounded,
              AppTheme.accent),
          const SizedBox(width: 12),
          _statCard(
              'High Urgency', '$high', Icons.warning_rounded, AppTheme.urgHigh),
          const SizedBox(width: 12),
          _statCard('Last Check', recent, Icons.calendar_today_rounded,
              AppTheme.lavender),
        ],
      ),
    );
  }

  Widget _statCard(String label, String value, IconData icon, Color color) {
    return Expanded(
      child: Container(
        padding: const EdgeInsets.all(14),
        decoration: BoxDecoration(
          color: AppTheme.cardDark,
          borderRadius: BorderRadius.circular(16),
        ),
        child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
          Icon(icon, color: color, size: 20),
          const SizedBox(height: 10),
          Text(value,
              style: const TextStyle(
                  fontSize: 16,
                  fontWeight: FontWeight.w700,
                  color: AppTheme.white)),
          const SizedBox(height: 2),
          Text(label,
              style: TextStyle(fontSize: 10, color: AppTheme.textSecond)),
        ]),
      ),
    );
  }

  Widget _buildCheckNowCard(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.fromLTRB(24, 20, 24, 0),
      child: GestureDetector(
        onTap: () {
          // Navigate to symptom checker tab (index 1)
          // We'll rely on the user tapping the bottom nav
        },
        child: Container(
          width: double.infinity,
          padding: const EdgeInsets.all(22),
          decoration: BoxDecoration(
            color: AppTheme.accent,
            borderRadius: BorderRadius.circular(20),
          ),
          child: Row(
            children: [
              Expanded(
                child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      const Text('Check Symptoms',
                          style: TextStyle(
                              fontSize: 18,
                              fontWeight: FontWeight.w700,
                              color: AppTheme.textDark)),
                      const SizedBox(height: 6),
                      Text(
                          'Describe what you feel\nand get AI-powered insights',
                          style: TextStyle(
                              fontSize: 12,
                              color: AppTheme.textDark.withValues(alpha: 0.7),
                              height: 1.5)),
                      const SizedBox(height: 16),
                      Container(
                        padding: const EdgeInsets.symmetric(
                            horizontal: 16, vertical: 8),
                        decoration: BoxDecoration(
                          color: AppTheme.textDark,
                          borderRadius: BorderRadius.circular(10),
                        ),
                        child: const Text('Start Now →',
                            style: TextStyle(
                                fontSize: 13,
                                fontWeight: FontWeight.w600,
                                color: AppTheme.accent)),
                      ),
                    ]),
              ),
              const Icon(Icons.health_and_safety_rounded,
                  size: 80, color: AppTheme.textDark),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildQuickActions() {
    final actions = [
      {
        'icon': Icons.medical_services_rounded,
        'label': 'Symptoms',
        'color': AppTheme.accent
      },
      {
        'icon': Icons.healing_rounded,
        'label': 'Conditions',
        'color': AppTheme.lavender
      },
      {
        'icon': Icons.history_rounded,
        'label': 'History',
        'color': AppTheme.accentSoft
      },
      {
        'icon': Icons.info_outline_rounded,
        'label': 'Disclaimer',
        'color': AppTheme.urgMedium
      },
    ];

    return Padding(
      padding: const EdgeInsets.fromLTRB(24, 24, 24, 0),
      child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
        const Text('Quick Actions',
            style: TextStyle(
                fontSize: 16,
                fontWeight: FontWeight.w600,
                color: AppTheme.white)),
        const SizedBox(height: 14),
        Row(
          children: actions.map((a) {
            final color = a['color'] as Color;
            return Expanded(
              child: Padding(
                padding: const EdgeInsets.only(right: 10),
                child: Column(children: [
                  Container(
                    width: 52,
                    height: 52,
                    decoration: BoxDecoration(
                      color: color.withValues(alpha: 0.15),
                      borderRadius: BorderRadius.circular(14),
                    ),
                    child: Icon(a['icon'] as IconData, color: color, size: 24),
                  ),
                  const SizedBox(height: 6),
                  Text(a['label'] as String,
                      style:
                          TextStyle(fontSize: 10, color: AppTheme.textSecond)),
                ]),
              ),
            );
          }).toList(),
        ),
      ]),
    );
  }

  Widget _buildRecentLabel() {
    return const Padding(
      padding: EdgeInsets.fromLTRB(24, 28, 24, 12),
      child: Text('Recent Checks',
          style: TextStyle(
              fontSize: 16,
              fontWeight: FontWeight.w600,
              color: AppTheme.white)),
    );
  }

  Widget _buildHistoryTile(dynamic h) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 5),
      child: Container(
        padding: const EdgeInsets.all(16),
        decoration: BoxDecoration(
          color: AppTheme.cardDark,
          borderRadius: BorderRadius.circular(14),
        ),
        child: Row(children: [
          Container(
            width: 40,
            height: 40,
            decoration: BoxDecoration(
              color: AppTheme.cardLight,
              borderRadius: BorderRadius.circular(12),
            ),
            child: const Icon(Icons.medical_information_rounded,
                color: AppTheme.accent, size: 20),
          ),
          const SizedBox(width: 12),
          Expanded(
            child:
                Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
              Text(
                h.symptoms.length > 40
                    ? '${h.symptoms.substring(0, 40)}...'
                    : h.symptoms,
                style: const TextStyle(
                    fontSize: 13,
                    fontWeight: FontWeight.w500,
                    color: AppTheme.white),
              ),
              const SizedBox(height: 4),
              Text(h.timestamp.toString().substring(0, 10),
                  style: TextStyle(fontSize: 11, color: AppTheme.textSecond)),
            ]),
          ),
          const SizedBox(width: 8),
          UrgencyBadge(level: h.urgencyLevel),
        ]),
      ),
    );
  }

  Widget _buildEmptyHistory() {
    return Padding(
      padding: const EdgeInsets.all(40),
      child: Column(children: [
        Icon(Icons.search_off_rounded, size: 48, color: AppTheme.textSecond),
        const SizedBox(height: 12),
        Text('No checks yet',
            style: TextStyle(fontSize: 15, color: AppTheme.textSecond)),
        const SizedBox(height: 4),
        Text('Use the Symptom Checker to get started',
            style: TextStyle(fontSize: 12, color: AppTheme.textSecond)),
      ]),
    );
  }
}
