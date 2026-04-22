import 'package:flutter/material.dart';
import '../../core/theme/app_theme.dart';

class NotificationScreen extends StatelessWidget {
  const NotificationScreen({super.key});

  @override
  Widget build(BuildContext context) {
    // Dummy notifications
    final notifications = [
      {
        'id': 'N001',
        'title': 'Tiket TKT-006 Diperbarui',
        'message': 'Status tiket Anda berubah menjadi In Progress',
        'type': 'update',
        'ticketId': 'TKT-006',
        'timestamp': DateTime.now(),
        'isRead': false,
      },
      {
        'id': 'N002',
        'title': 'Komentar pada TKT-002',
        'message': 'Diatul Haqi menambahkan komentar pada tiket Anda',
        'type': 'comment',
        'ticketId': 'TKT-002',
        'timestamp': DateTime.now().subtract(const Duration(hours: 2)),
        'isRead': false,
      },
      {
        'id': 'N003',
        'title': 'Tiket TKT-003 Terselesaikan',
        'message': 'Tiket Keyboard error telah ditandai sebagai selesai',
        'type': 'resolved',
        'ticketId': 'TKT-003',
        'timestamp': DateTime.now().subtract(const Duration(days: 1)),
        'isRead': true,
      },
      {
        'id': 'N004',
        'title': 'Tiket Baru Ditugaskan',
        'message': 'Anda ditugaskan untuk menangani tiket TKT-010',
        'type': 'assigned',
        'ticketId': 'TKT-010',
        'timestamp': DateTime.now().subtract(const Duration(days: 2)),
        'isRead': true,
      },
      {
        'id': 'N005',
        'title': 'Reminder: TKT-005 Hampir Jatuh Tempo',
        'message': 'Tiket Software lisensi expired akan jatuh tempo dalam 12 jam',
        'type': 'warning',
        'ticketId': 'TKT-005',
        'timestamp': DateTime.now().subtract(const Duration(hours: 5)),
        'isRead': false,
      },
    ];

    return Scaffold(
      backgroundColor: AppColors.bg,
      appBar: AppBar(
        title: const Text('Notifikasi'),
        elevation: 0.5,
        actions: [
          if (notifications.any((n) => !(n['isRead'] as bool)))
            TextButton(
              onPressed: () {
                ScaffoldMessenger.of(context).showSnackBar(
                  const SnackBar(content: Text('Semua notifikasi ditandai sebagai dibaca')),
                );
              },
              child: const Text(
                'Tandai Semua',
                style: TextStyle(
                  color: AppColors.primary,
                  fontWeight: FontWeight.w600,
                ),
              ),
            ),
        ],
      ),
      body: ListView.builder(
        itemCount: notifications.length,
        itemBuilder: (context, index) {
          final notif = notifications[index];
          return _NotificationCard(
            title: notif['title'] as String,
            message: notif['message'] as String,
            type: notif['type'] as String,
            timestamp: notif['timestamp'] as DateTime,
            isRead: notif['isRead'] as bool,
            onTap: () {
              ScaffoldMessenger.of(context).showSnackBar(
                SnackBar(
                  content: Text('Navigasi ke ${notif['ticketId']}'),
                ),
              );
            },
          );
        },
      ),
    );
  }
}

class _NotificationCard extends StatelessWidget {
  final String title;
  final String message;
  final String type;
  final DateTime timestamp;
  final bool isRead;
  final VoidCallback onTap;

  const _NotificationCard({
    required this.title,
    required this.message,
    required this.type,
    required this.timestamp,
    required this.isRead,
    required this.onTap,
  });

  Color _getTypeColor() {
    switch (type) {
      case 'update':
        return AppColors.primary;
      case 'comment':
        return AppColors.info;
      case 'resolved':
        return AppColors.success;
      case 'assigned':
        return AppColors.statusInProgress;
      case 'warning':
        return AppColors.warning;
      default:
        return AppColors.textSecondary;
    }
  }

  IconData _getTypeIcon() {
    switch (type) {
      case 'update':
        return Icons.update;
      case 'comment':
        return Icons.comment;
      case 'resolved':
        return Icons.check_circle;
      case 'assigned':
        return Icons.assignment;
      case 'warning':
        return Icons.warning;
      default:
        return Icons.notifications;
    }
  }

  String _formatTime(DateTime date) {
    final now = DateTime.now();
    final diff = now.difference(date);

    if (diff.inMinutes < 1) {
      return 'Sekarang';
    } else if (diff.inHours < 1) {
      return '${diff.inMinutes} menit lalu';
    } else if (diff.inDays < 1) {
      return '${diff.inHours} jam lalu';
    } else if (diff.inDays < 7) {
      return '${diff.inDays} hari lalu';
    } else {
      return '${date.day}/${date.month}/${date.year}';
    }
  }

  @override
  Widget build(BuildContext context) {
    return Card(
      margin: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
      color: isRead ? AppColors.surface : AppColors.primaryLight,
      child: InkWell(
        onTap: onTap,
        borderRadius: BorderRadius.circular(12),
        child: Padding(
          padding: const EdgeInsets.all(16),
          child: Row(
            children: [
              Container(
                padding: const EdgeInsets.all(10),
                decoration: BoxDecoration(
                  color: _getTypeColor().withOpacity(0.2),
                  borderRadius: BorderRadius.circular(8),
                ),
                child: Icon(
                  _getTypeIcon(),
                  color: _getTypeColor(),
                  size: 20,
                ),
              ),
              const SizedBox(width: 12),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        Expanded(
                          child: Text(
                            title,
                            style: TextStyle(
                              fontSize: 14,
                              fontWeight: isRead ? FontWeight.w500 : FontWeight.w600,
                              color: AppColors.textPrimary,
                            ),
                          ),
                        ),
                        if (!isRead)
                          Container(
                            width: 8,
                            height: 8,
                            decoration: const BoxDecoration(
                              color: AppColors.primary,
                              shape: BoxShape.circle,
                            ),
                          ),
                      ],
                    ),
                    const SizedBox(height: 4),
                    Text(
                      message,
                      maxLines: 2,
                      overflow: TextOverflow.ellipsis,
                      style: const TextStyle(
                        fontSize: 12,
                        color: AppColors.textSecondary,
                        height: 1.4,
                      ),
                    ),
                    const SizedBox(height: 6),
                    Text(
                      _formatTime(timestamp),
                      style: const TextStyle(
                        fontSize: 11,
                        color: AppColors.textTertiary,
                      ),
                    ),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
