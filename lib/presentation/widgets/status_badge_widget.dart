import 'package:flutter/material.dart';
import '../../core/theme/app_theme.dart';

class StatusBadge extends StatelessWidget {
  final String status;
  final double? fontSize;
  
  const StatusBadge({super.key, required this.status, this.fontSize = 12});

  Color getBackgroundColor() {
    switch (status.toLowerCase()) {
      case "open":
        return AppColors.statusOpen.withOpacity(0.1);
      case "in progress":
        return AppColors.statusInProgress.withOpacity(0.1);
      case "resolved":
        return AppColors.statusResolved.withOpacity(0.1);
      case "closed":
        return AppColors.statusClosed.withOpacity(0.1);
      default:
        return AppColors.textTertiary.withOpacity(0.1);
    }
  }

  Color getTextColor() {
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

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
      decoration: BoxDecoration(
        color: getBackgroundColor(),
        borderRadius: BorderRadius.circular(20),
      ),
      child: Text(
        status,
        style: TextStyle(
          color: getTextColor(),
          fontSize: fontSize,
          fontWeight: FontWeight.w600,
        ),
      ),
    );
  }
}

class PriorityBadge extends StatelessWidget {
  final String priority;
  final double? fontSize;
  
  const PriorityBadge({super.key, required this.priority, this.fontSize = 12});

  Color getBackgroundColor() {
    switch (priority.toLowerCase()) {
      case "critical":
        return AppColors.priorityCritical.withOpacity(0.1);
      case "high":
        return AppColors.priorityHigh.withOpacity(0.1);
      case "medium":
        return AppColors.priorityMedium.withOpacity(0.1);
      case "low":
        return AppColors.priorityLow.withOpacity(0.1);
      default:
        return AppColors.textTertiary.withOpacity(0.1);
    }
  }

  Color getTextColor() {
    switch (priority.toLowerCase()) {
      case "critical":
        return AppColors.priorityCritical;
      case "high":
        return AppColors.priorityHigh;
      case "medium":
        return AppColors.priorityMedium;
      case "low":
        return AppColors.priorityLow;
      default:
        return AppColors.textSecondary;
    }
  }

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
      decoration: BoxDecoration(
        color: getBackgroundColor(),
        borderRadius: BorderRadius.circular(20),
      ),
      child: Text(
        priority,
        style: TextStyle(
          color: getTextColor(),
          fontSize: fontSize,
          fontWeight: FontWeight.w600,
        ),
      ),
    );
  }
}