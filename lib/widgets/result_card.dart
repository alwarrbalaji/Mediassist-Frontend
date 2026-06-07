import 'package:flutter/material.dart';
import '../models/symptom_response.dart';
import '../theme/app_theme.dart';
import 'urgency_badge.dart';

class ResultCard extends StatelessWidget {
  final SymptomResponse result;
  const ResultCard({super.key, required this.result});

  @override
  Widget build(BuildContext context) {
    return Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
      const Text('Analysis Result',
          style: TextStyle(
              fontSize: 16,
              fontWeight: FontWeight.w600,
              color: AppTheme.white)),
      const SizedBox(height: 14),

      // Urgency banner
      _urgencyBanner(),
      const SizedBox(height: 14),

      // Conditions
      _section('Possible Conditions', result.possibleConditions,
          Icons.medical_services_rounded),
      const SizedBox(height: 12),

      // Next steps
      _section(
          'Recommended Next Steps', result.nextSteps, Icons.list_alt_rounded),
      const SizedBox(height: 12),

      // Visit doctor
      _section('Doctor Visit Advice', result.visitDoctorAdvice,
          Icons.local_hospital_rounded),
      const SizedBox(height: 12),

      // Sources
      if (result.sources.isNotEmpty) _sourcesCard(),
      const SizedBox(height: 12),

      // Disclaimer
      _disclaimerCard(),
    ]);
  }

  Widget _urgencyBanner() {
    Color bg;
    Color textColor;
    IconData icon;
    String title;

    switch (result.urgencyLevel) {
      case 'HIGH':
        bg = AppTheme.urgHigh.withValues(alpha: 0.15);
        textColor = AppTheme.urgHigh;
        icon = Icons.emergency_rounded;
        title = 'High Urgency — Visit Emergency Room';
        break;
      case 'MEDIUM':
        bg = AppTheme.urgMedium.withValues(alpha: 0.15);
        textColor = AppTheme.urgMedium;
        icon = Icons.warning_amber_rounded;
        title = 'Moderate — See a Doctor in 24-48h';
        break;
      default:
        bg = AppTheme.urgLow.withValues(alpha: 0.15);
        textColor = AppTheme.urgLow;
        icon = Icons.check_circle_outline_rounded;
        title = 'Low Urgency — Monitor Symptoms';
    }

    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: bg,
        borderRadius: BorderRadius.circular(14),
        border: Border.all(color: textColor.withValues(alpha: 0.3)),
      ),
      child: Row(children: [
        Icon(icon, color: textColor, size: 28),
        const SizedBox(width: 12),
        Expanded(
          child:
              Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
            Row(children: [
              Text('Urgency Level  ',
                  style: TextStyle(
                      fontSize: 12, color: textColor.withValues(alpha: 0.8))),
              UrgencyBadge(level: result.urgencyLevel),
            ]),
            const SizedBox(height: 4),
            Text(title,
                style: TextStyle(
                    fontSize: 14,
                    fontWeight: FontWeight.w600,
                    color: textColor)),
          ]),
        ),
      ]),
    );
  }

  Widget _section(String title, String content, IconData icon) {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: AppTheme.cardDark,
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
                fontSize: 13, color: AppTheme.white, height: 1.7)),
      ]),
    );
  }

  Widget _sourcesCard() {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: AppTheme.accent.withValues(alpha: 0.08),
        borderRadius: BorderRadius.circular(14),
        border: Border.all(color: AppTheme.accent.withValues(alpha: 0.2)),
      ),
      child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
        const Text('Sources Referenced',
            style: TextStyle(
                fontSize: 12,
                fontWeight: FontWeight.w600,
                color: AppTheme.accent)),
        const SizedBox(height: 8),
        ...result.sources.map((s) => Padding(
              padding: const EdgeInsets.only(bottom: 4),
              child: Row(children: [
                const Icon(Icons.link_rounded,
                    size: 14, color: AppTheme.accentSoft),
                const SizedBox(width: 6),
                Expanded(
                    child: Text(s,
                        style: const TextStyle(
                            fontSize: 12, color: AppTheme.accentSoft))),
              ]),
            )),
      ]),
    );
  }

  Widget _disclaimerCard() {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(14),
      decoration: BoxDecoration(
        color: AppTheme.cardLight,
        borderRadius: BorderRadius.circular(12),
      ),
      child: Text(result.disclaimer,
          style:
              TextStyle(fontSize: 11, color: AppTheme.textSecond, height: 1.6)),
    );
  }
}
