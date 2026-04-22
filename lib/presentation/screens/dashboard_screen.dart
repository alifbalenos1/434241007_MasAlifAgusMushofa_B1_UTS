import 'package:flutter/material.dart';
import '../../core/theme/app_theme.dart';
import '../../data/dummy/ticket_dummy.dart';
import '../widgets/stat_card_widget.dart';
import '../widgets/status_chart_widget.dart';
import '../widgets/ticket_card_widget.dart';
import 'ticket_detail_screen.dart';

class DashboardScreen extends StatelessWidget {
  const DashboardScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final stats = getTicketStats();
    final recentTickets = tickets.length > 5 ? tickets.sublist(0, 5) : tickets;

    return Scaffold(
      backgroundColor: AppColors.bg,
      body: SafeArea(
        child: SingleChildScrollView(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              // Header
              Padding(
                padding: const EdgeInsets.fromLTRB(16, 16, 16, 8),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    const Text(
                      'Dashboard',
                      style: TextStyle(
                        fontSize: 24,
                        fontWeight: FontWeight.bold,
                        color: AppColors.textPrimary,
                      ),
                    ),
                    const SizedBox(height: 4),
                    Text(
                      'Selamat datang kembali',
                      style: TextStyle(
                        fontSize: 13,
                        color: AppColors.textSecondary,
                      ),
                    ),
                  ],
                ),
              ),
              const SizedBox(height: 16),

              // Stats Grid
              Padding(
                padding: const EdgeInsets.symmetric(horizontal: 16),
                child: GridView.count(
                  crossAxisCount: 2,
                  crossAxisSpacing: 12,
                  mainAxisSpacing: 12,
                  shrinkWrap: true,
                  physics: const NeverScrollableScrollPhysics(),
                  children: [
                    StatCard(
                      label: 'Total Tiket',
                      value: '${stats['total']}',
                      icon: Icons.assignment,
                      backgroundColor: AppColors.primary,
                      iconColor: AppColors.primary,
                    ),
                    StatCard(
                      label: 'Terbuka',
                      value: '${stats['open']}',
                      icon: Icons.notifications_active,
                      backgroundColor: AppColors.statusOpen,
                      iconColor: AppColors.statusOpen,
                    ),
                    StatCard(
                      label: 'Proses',
                      value: '${stats['inProgress']}',
                      icon: Icons.hourglass_bottom,
                      backgroundColor: AppColors.statusInProgress,
                      iconColor: AppColors.statusInProgress,
                    ),
                    StatCard(
                      label: 'Terselesaikan',
                      value: '${stats['resolved']}',
                      icon: Icons.check_circle,
                      backgroundColor: AppColors.statusResolved,
                      iconColor: AppColors.statusResolved,
                    ),
                  ],
                ),
              ),
              const SizedBox(height: 24),

              // Status Distribution
              Padding(
                padding: const EdgeInsets.symmetric(horizontal: 16),
                child: SimpleStatusChart(statusData: stats),
              ),
              const SizedBox(height: 24),

              // Tiket Terbaru Header
              Padding(
                padding: const EdgeInsets.symmetric(horizontal: 16),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    const Text(
                      'Tiket Terbaru',
                      style: TextStyle(
                        fontSize: 16,
                        fontWeight: FontWeight.w600,
                        color: AppColors.textPrimary,
                      ),
                    ),
                    TextButton(
                      onPressed: () {
                        // Navigate to ticket list
                      },
                      child: const Text(
                        'Lihat Semua',
                        style: TextStyle(
                          fontSize: 12,
                          color: AppColors.primary,
                          fontWeight: FontWeight.w600,
                        ),
                      ),
                    ),
                  ],
                ),
              ),
              const SizedBox(height: 8),

              // Recent Tickets List
              ...recentTickets.map((ticket) {
                return TicketCard(
                  ticket: ticket,
                  onTap: () {
                    Navigator.push(
                      context,
                      MaterialPageRoute(
                        builder: (_) => TicketDetailScreen(ticket: ticket),
                      ),
                    );
                  },
                );
              }).toList(),
              const SizedBox(height: 16),
            ],
          ),
        ),
      ),
    );
  }
}