import 'package:flutter/material.dart';
import '../../core/theme/app_theme.dart';

class SimpleStatusChart extends StatelessWidget {
  final Map<String, int> statusData;

  const SimpleStatusChart({super.key, required this.statusData});

  @override
  Widget build(BuildContext context) {
    int total = statusData.values.fold(0, (a, b) => a + b);
    
    return Card(
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const Text(
              "Status Distribution",
              style: TextStyle(
                fontSize: 16,
                fontWeight: FontWeight.w600,
                color: AppColors.textPrimary,
              ),
            ),
            const SizedBox(height: 16),
            
            // Simple bar representation
            ...statusData.entries.map((entry) {
              final percentage = total > 0 ? (entry.value / total * 100).toStringAsFixed(0) : "0";
              final color = _getColorForStatus(entry.key);
              
              return Padding(
                padding: const EdgeInsets.only(bottom: 12),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        Text(
                          entry.key,
                          style: const TextStyle(
                            fontSize: 13,
                            color: AppColors.textSecondary,
                          ),
                        ),
                        Text(
                          "${entry.value} (${percentage}%)",
                          style: const TextStyle(
                            fontSize: 13,
                            fontWeight: FontWeight.w600,
                            color: AppColors.textPrimary,
                          ),
                        ),
                      ],
                    ),
                    const SizedBox(height: 6),
                    ClipRRect(
                      borderRadius: BorderRadius.circular(4),
                      child: LinearProgressIndicator(
                        value: entry.value / total,
                        minHeight: 6,
                        backgroundColor: color.withOpacity(0.1),
                        valueColor: AlwaysStoppedAnimation<Color>(color),
                      ),
                    ),
                  ],
                ),
              );
            }).toList(),
          ],
        ),
      ),
    );
  }

  Color _getColorForStatus(String status) {
    switch (status.toLowerCase()) {
      case "open":
        return AppColors.statusOpen;
      case "in progress":
        return AppColors.statusInProgress;
      case "resolved":
        return AppColors.statusResolved;
      case "closed":
        return AppColors.statusClosed;
      default:
        return AppColors.textSecondary;
    }
  }
}
