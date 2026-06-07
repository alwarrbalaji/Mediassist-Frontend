import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../providers/auth_provider.dart';
import '../providers/symptom_provider.dart';
import '../theme/app_theme.dart';
import '../widgets/result_card.dart';

class SymptomCheckerScreen extends StatefulWidget {
  const SymptomCheckerScreen({super.key});

  @override
  State<SymptomCheckerScreen> createState() => _SymptomCheckerScreenState();
}

class _SymptomCheckerScreenState extends State<SymptomCheckerScreen> {
  final TextEditingController _controller = TextEditingController();
  final Set<String> _selected = {};

  final List<String> _quickSymptoms = [
    'Headache',
    'Fever',
    'Cough',
    'Fatigue',
    'Nausea',
    'Chest Pain',
    'Dizziness',
    'Shortness of Breath',
    'Sore Throat',
    'Body Ache',
    'Vomiting',
    'Rash',
  ];

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  Future<void> _analyze() async {
    final text = _controller.text.trim();
    if (text.isEmpty) {
      ScaffoldMessenger.of(context).showSnackBar(const SnackBar(
          content: Text('Please describe your symptoms'),
          backgroundColor: AppTheme.urgMedium));
      return;
    }
    final token = context.read<AuthProvider>().token ?? '';
    await context.read<SymptomProvider>().analyzeSymptoms(text, token);
  }

  void _toggleSymptom(String s) {
    setState(() {
      if (_selected.contains(s)) {
        _selected.remove(s);
      } else {
        _selected.add(s);
      }
      _controller.text = _selected.join(', ');
    });
  }

  @override
  Widget build(BuildContext context) {
    final sp = context.watch<SymptomProvider>();

    return Scaffold(
      backgroundColor: AppTheme.darkBg,
      body: SafeArea(
        child: SingleChildScrollView(
          padding: const EdgeInsets.symmetric(horizontal: 24),
          child:
              Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
            const SizedBox(height: 24),

            // Header
            const Text('Symptom Checker',
                style: TextStyle(
                    fontSize: 22,
                    fontWeight: FontWeight.w700,
                    color: AppTheme.white)),
            const SizedBox(height: 6),
            Text('Tap symptoms or type in detail below',
                style: TextStyle(fontSize: 13, color: AppTheme.textSecond)),
            const SizedBox(height: 24),

            // Disclaimer
            _disclaimerBanner(),
            const SizedBox(height: 24),

            // Quick Symptom chips
            const Text('Common Symptoms',
                style: TextStyle(
                    fontSize: 14,
                    fontWeight: FontWeight.w600,
                    color: AppTheme.white)),
            const SizedBox(height: 12),
            Wrap(
              spacing: 8,
              runSpacing: 8,
              children: _quickSymptoms.map((s) {
                final sel = _selected.contains(s);
                return GestureDetector(
                  onTap: () => _toggleSymptom(s),
                  child: AnimatedContainer(
                    duration: const Duration(milliseconds: 180),
                    padding:
                        const EdgeInsets.symmetric(horizontal: 14, vertical: 8),
                    decoration: BoxDecoration(
                      color: sel ? AppTheme.accent : AppTheme.cardDark,
                      borderRadius: BorderRadius.circular(10),
                      border: Border.all(
                        color: sel ? AppTheme.accent : AppTheme.cardLight,
                        width: 1,
                      ),
                    ),
                    child: Text(
                      s,
                      style: TextStyle(
                        fontSize: 13,
                        fontWeight: FontWeight.w500,
                        color: sel ? AppTheme.textDark : AppTheme.textSecond,
                      ),
                    ),
                  ),
                );
              }).toList(),
            ),
            const SizedBox(height: 24),

            // Text input
            const Text('Describe in Detail',
                style: TextStyle(
                    fontSize: 14,
                    fontWeight: FontWeight.w600,
                    color: AppTheme.white)),
            const SizedBox(height: 10),
            TextField(
              controller: _controller,
              maxLines: 5,
              style: const TextStyle(color: AppTheme.white, fontSize: 14),
              decoration: InputDecoration(
                hintText:
                    'e.g. I have had a persistent headache for 2 days along with mild fever and fatigue...',
                hintStyle: TextStyle(
                    color: AppTheme.textSecond, fontSize: 13, height: 1.5),
                alignLabelWithHint: true,
              ),
            ),
            const SizedBox(height: 8),
            Align(
              alignment: Alignment.centerRight,
              child: TextButton.icon(
                onPressed: () {
                  _controller.clear();
                  setState(() => _selected.clear());
                  context.read<SymptomProvider>().clearResult();
                },
                icon: const Icon(Icons.refresh_rounded,
                    size: 16, color: AppTheme.textSecond),
                label: Text('Clear all',
                    style: TextStyle(fontSize: 12, color: AppTheme.textSecond)),
              ),
            ),
            const SizedBox(height: 20),

            // Analyze button
            SizedBox(
              width: double.infinity,
              height: 54,
              child: ElevatedButton.icon(
                onPressed: sp.isLoading ? null : _analyze,
                icon: sp.isLoading
                    ? const SizedBox(
                        width: 20,
                        height: 20,
                        child: CircularProgressIndicator(
                            strokeWidth: 2.5, color: AppTheme.textDark))
                    : const Icon(Icons.search_rounded, size: 20),
                label: Text(sp.isLoading ? 'Analyzing...' : 'Analyze Symptoms'),
              ),
            ),
            const SizedBox(height: 28),

            // Results
            if (sp.error != null)
              Container(
                width: double.infinity,
                padding: const EdgeInsets.all(16),
                decoration: BoxDecoration(
                  color: AppTheme.urgHigh.withValues(alpha: 0.15),
                  borderRadius: BorderRadius.circular(14),
                  border: Border.all(
                      color: AppTheme.urgHigh.withValues(alpha: 0.4)),
                ),
                child: Text(sp.error!,
                    style:
                        const TextStyle(color: AppTheme.urgHigh, fontSize: 13)),
              ),

            if (sp.result != null) ResultCard(result: sp.result!),

            const SizedBox(height: 32),
          ]),
        ),
      ),
    );
  }

  Widget _disclaimerBanner() {
    return Container(
      padding: const EdgeInsets.all(14),
      decoration: BoxDecoration(
        color: AppTheme.urgMedium.withValues(alpha: 0.12),
        borderRadius: BorderRadius.circular(12),
        border: Border.all(color: AppTheme.urgMedium.withValues(alpha: 0.3)),
      ),
      child: Row(crossAxisAlignment: CrossAxisAlignment.start, children: [
        const Icon(Icons.info_outline_rounded,
            color: AppTheme.urgMedium, size: 18),
        const SizedBox(width: 10),
        Expanded(
          child: Text(
            'For informational purposes only. Not a substitute for professional medical advice. Always consult a doctor.',
            style:
                TextStyle(fontSize: 12, color: AppTheme.urgMedium, height: 1.5),
          ),
        ),
      ]),
    );
  }
}
