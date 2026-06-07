import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../providers/auth_provider.dart';
import '../providers/history_provider.dart';
import '../theme/app_theme.dart';
import '../widgets/urgency_badge.dart';
import '../models/history_item.dart';

class HistoryScreen extends StatefulWidget {
  const HistoryScreen({super.key});

  @override
  State<HistoryScreen> createState() => _HistoryScreenState();
}

class _HistoryScreenState extends State<HistoryScreen> {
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
    final history = context.watch<HistoryProvider>();
    final token = context.watch<AuthProvider>().token ?? '';

    return Scaffold(
      backgroundColor: AppTheme.darkBg,
      body: SafeArea(
        child: Column(children: [
          _buildHeader(),
          Expanded(
            child: history.isLoading
                ? const Center(
                    child: CircularProgressIndicator(color: AppTheme.accent))
                : history.history.isEmpty
                    ? _buildEmpty()
                    : RefreshIndicator(
                        color: AppTheme.accent,
                        backgroundColor: AppTheme.cardDark,
                        onRefresh: () => history.loadHistory(token),
                        child: ListView.builder(
                          padding: const EdgeInsets.symmetric(
                              horizontal: 24, vertical: 8),
                          itemCount: history.history.length,
                          itemBuilder: (ctx, i) => _buildCard(
                              ctx, history.history[i], token, history),
                        ),
                      ),
          ),
        ]),
      ),
    );
  }

  Widget _buildHeader() {
    return Padding(
      padding: const EdgeInsets.fromLTRB(24, 24, 24, 12),
      child: Row(children: [
        const Text('Check History',
            style: TextStyle(
                fontSize: 22,
                fontWeight: FontWeight.w700,
                color: AppTheme.white)),
        const Spacer(),
        Container(
          padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
          decoration: BoxDecoration(
            color: AppTheme.cardDark,
            borderRadius: BorderRadius.circular(10),
          ),
          child: Text('Past Records',
              style: TextStyle(fontSize: 11, color: AppTheme.textSecond)),
        ),
      ]),
    );
  }

  Widget _buildCard(
      BuildContext context, HistoryItem h, String token, HistoryProvider hp) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 14),
      child: Dismissible(
        key: Key(h.id),
        direction: DismissDirection.endToStart,
        background: Container(
          alignment: Alignment.centerRight,
          padding: const EdgeInsets.only(right: 20),
          decoration: BoxDecoration(
            color: AppTheme.urgHigh.withValues(alpha: 0.2),
            borderRadius: BorderRadius.circular(16),
          ),
          child: const Icon(Icons.delete_rounded,
              color: AppTheme.urgHigh, size: 24),
        ),
        confirmDismiss: (_) async {
          return await showDialog<bool>(
            context: context,
            builder: (_) => AlertDialog(
              backgroundColor: AppTheme.cardDark,
              title: const Text('Delete Record',
                  style: TextStyle(color: AppTheme.white)),
              content: const Text('Remove this history entry?',
                  style: TextStyle(color: AppTheme.textSecond)),
              actions: [
                TextButton(
                    onPressed: () => Navigator.pop(context, false),
                    child: Text('Cancel',
                        style: TextStyle(color: AppTheme.textSecond))),
                TextButton(
                    onPressed: () => Navigator.pop(context, true),
                    child: const Text('Delete',
                        style: TextStyle(color: AppTheme.urgHigh))),
              ],
            ),
          );
        },
        onDismissed: (_) => hp.deleteEntry(h.id, token),
        child: GestureDetector(
          onTap: () => _showDetail(context, h),
          child: Container(
            padding: const EdgeInsets.all(18),
            decoration: BoxDecoration(
              color: AppTheme.cardDark,
              borderRadius: BorderRadius.circular(16),
            ),
            child:
                Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
              Row(children: [
                Container(
                  width: 36,
                  height: 36,
                  decoration: BoxDecoration(
                    color: AppTheme.cardLight,
                    borderRadius: BorderRadius.circular(10),
                  ),
                  child: const Icon(Icons.medical_information_rounded,
                      color: AppTheme.accent, size: 18),
                ),
                const SizedBox(width: 12),
                Expanded(
                  child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          h.symptoms.length > 45
                              ? '${h.symptoms.substring(0, 45)}...'
                              : h.symptoms,
                          style: const TextStyle(
                              fontSize: 13,
                              fontWeight: FontWeight.w500,
                              color: AppTheme.white),
                        ),
                        const SizedBox(height: 3),
                        Text(_formatDate(h.timestamp),
                            style: TextStyle(
                                fontSize: 11, color: AppTheme.textSecond)),
                      ]),
                ),
                UrgencyBadge(level: h.urgencyLevel),
              ]),
              const SizedBox(height: 12),
              Container(height: 1, color: AppTheme.cardLight),
              const SizedBox(height: 12),
              Text(
                h.possibleConditions.length > 80
                    ? '${h.possibleConditions.substring(0, 80)}...'
                    : h.possibleConditions,
                style: TextStyle(
                    fontSize: 12, color: AppTheme.textSecond, height: 1.5),
              ),
              const SizedBox(height: 8),
              Align(
                alignment: Alignment.centerRight,
                child: Text('Tap to see full details →',
                    style: TextStyle(fontSize: 11, color: AppTheme.accent)),
              ),
            ]),
          ),
        ),
      ),
    );
  }

  void _showDetail(BuildContext context, HistoryItem h) {
    showModalBottomSheet(
      context: context,
      isScrollControlled: true,
      backgroundColor: AppTheme.cardDark,
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(top: Radius.circular(24)),
      ),
      builder: (_) => DraggableScrollableSheet(
        expand: false,
        initialChildSize: 0.85,
        maxChildSize: 0.95,
        builder: (_, sc) => SingleChildScrollView(
          controller: sc,
          padding: const EdgeInsets.all(24),
          child:
              Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
            Center(
                child: Container(
              width: 40,
              height: 4,
              decoration: BoxDecoration(
                  color: AppTheme.cardLight,
                  borderRadius: BorderRadius.circular(2)),
            )),
            const SizedBox(height: 20),
            Row(children: [
              const Expanded(
                  child: Text('Check Details',
                      style: TextStyle(
                          fontSize: 18,
                          fontWeight: FontWeight.w700,
                          color: AppTheme.white))),
              UrgencyBadge(level: h.urgencyLevel),
            ]),
            const SizedBox(height: 6),
            Text(_formatDate(h.timestamp),
                style: TextStyle(fontSize: 12, color: AppTheme.textSecond)),
            const SizedBox(height: 20),
            _detailSection(
                'Symptoms Reported', h.symptoms, Icons.edit_note_rounded),
            _detailSection('Possible Conditions', h.possibleConditions,
                Icons.medical_services_rounded),
            _detailSection('Next Steps', h.nextSteps, Icons.list_alt_rounded),
            if (h.sources.isNotEmpty) ...[
              const SizedBox(height: 16),
              const Text('Sources',
                  style: TextStyle(
                      fontSize: 13,
                      fontWeight: FontWeight.w600,
                      color: AppTheme.white)),
              const SizedBox(height: 8),
              ...h.sources.map((s) => Padding(
                    padding: const EdgeInsets.only(bottom: 6),
                    child: Row(children: [
                      const Icon(Icons.link_rounded,
                          size: 14, color: AppTheme.accent),
                      const SizedBox(width: 6),
                      Expanded(
                          child: Text(s,
                              style: const TextStyle(
                                  fontSize: 12, color: AppTheme.accent))),
                    ]),
                  )),
            ],
            const SizedBox(height: 32),
          ]),
        ),
      ),
    );
  }

  Widget _detailSection(String title, String content, IconData icon) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 16),
      child: Container(
        width: double.infinity,
        padding: const EdgeInsets.all(16),
        decoration: BoxDecoration(
          color: AppTheme.cardLight,
          borderRadius: BorderRadius.circular(14),
        ),
        child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
          Row(children: [
            Icon(icon, color: AppTheme.accent, size: 16),
            const SizedBox(width: 8),
            Text(title,
                style: const TextStyle(
                    fontSize: 12,
                    fontWeight: FontWeight.w600,
                    color: AppTheme.accent)),
          ]),
          const SizedBox(height: 10),
          Text(content,
              style: const TextStyle(
                  fontSize: 13, color: AppTheme.white, height: 1.6)),
        ]),
      ),
    );
  }

  Widget _buildEmpty() {
    return Center(
      child: Column(mainAxisSize: MainAxisSize.min, children: [
        Icon(Icons.history_toggle_off_rounded,
            size: 60, color: AppTheme.textSecond),
        const SizedBox(height: 16),
        const Text('No history yet',
            style: TextStyle(
                fontSize: 16,
                fontWeight: FontWeight.w600,
                color: AppTheme.white)),
        const SizedBox(height: 8),
        Text('Your symptom checks will appear here',
            style: TextStyle(fontSize: 13, color: AppTheme.textSecond)),
      ]),
    );
  }

  String _formatDate(String raw) {
    try {
      return raw.substring(0, 10).split('-').reversed.join(' / ');
    } catch (_) {
      return raw;
    }
  }
}
