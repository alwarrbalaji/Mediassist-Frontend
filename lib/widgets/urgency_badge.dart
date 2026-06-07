import 'package:flutter/material.dart';
import '../theme/app_theme.dart';

class UrgencyBadge extends StatelessWidget {
  final String level;
  const UrgencyBadge({super.key, required this.level});

  @override
  Widget build(BuildContext context) {
    Color color;
    String label;
    switch (level) {
      case 'HIGH':
        color = AppTheme.urgHigh;
        label = 'HIGH';
        break;
      case 'MEDIUM':
        color = AppTheme.urgMedium;
        label = 'MED';
        break;
      default:
        color = AppTheme.urgLow;
        label = 'LOW';
    }
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
      decoration: BoxDecoration(
        color: color.withValues(alpha: 0.18),
        borderRadius: BorderRadius.circular(8),
        border: Border.all(color: color.withValues(alpha: 0.4)),
      ),
      child: Text(label,
          style: TextStyle(
              fontSize: 11, fontWeight: FontWeight.w700, color: color)),
    );
  }
}
