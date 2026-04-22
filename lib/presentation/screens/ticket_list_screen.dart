import 'package:flutter/material.dart';
import '../../core/theme/app_theme.dart';
import '../../data/dummy/ticket_dummy.dart';
import '../widgets/ticket_card_widget.dart';
import 'ticket_detail_screen.dart';

class TicketListScreen extends StatefulWidget {
  const TicketListScreen({super.key});

  @override
  State<TicketListScreen> createState() => _TicketListScreenState();
}

class _TicketListScreenState extends State<TicketListScreen> {
  late List<dynamic> filteredTickets;
  String searchQuery = '';
  String selectedFilter = 'All';

  @override
  void initState() {
    super.initState();
    filteredTickets = List.from(tickets);
  }

  void _filterTickets() {
    setState(() {
      filteredTickets = tickets.where((ticket) {
        final matchesSearch = ticket.title.toLowerCase().contains(searchQuery.toLowerCase()) ||
            ticket.id.toLowerCase().contains(searchQuery.toLowerCase()) ||
            ticket.category.toLowerCase().contains(searchQuery.toLowerCase());

        final matchesFilter = selectedFilter == 'All' || ticket.status == selectedFilter;

        return matchesSearch && matchesFilter;
      }).toList();
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.bg,
      appBar: AppBar(
        title: const Text('Tiket'),
        elevation: 0,
        backgroundColor: AppColors.surface,
      ),
      body: Column(
        children: [
          // Search Bar
          Padding(
            padding: const EdgeInsets.fromLTRB(16, 12, 16, 12),
            child: TextField(
              onChanged: (value) {
                searchQuery = value;
                _filterTickets();
              },
              decoration: InputDecoration(
                hintText: 'Cari tiket...',
                prefixIcon: const Icon(Icons.search),
                prefixIconColor: AppColors.textTertiary,
              ),
            ),
          ),

          // Filter Chips
          SingleChildScrollView(
            scrollDirection: Axis.horizontal,
            padding: const EdgeInsets.symmetric(horizontal: 16),
            child: Row(
              children: [
                _FilterChip(
                  label: 'Semua',
                  isSelected: selectedFilter == 'All',
                  onTap: () {
                    setState(() => selectedFilter = 'All');
                    _filterTickets();
                  },
                ),
                const SizedBox(width: 8),
                _FilterChip(
                  label: 'Terbuka',
                  isSelected: selectedFilter == 'Open',
                  onTap: () {
                    setState(() => selectedFilter = 'Open');
                    _filterTickets();
                  },
                ),
                const SizedBox(width: 8),
                _FilterChip(
                  label: 'Proses',
                  isSelected: selectedFilter == 'In Progress',
                  onTap: () {
                    setState(() => selectedFilter = 'In Progress');
                    _filterTickets();
                  },
                ),
                const SizedBox(width: 8),
                _FilterChip(
                  label: 'Terselesaikan',
                  isSelected: selectedFilter == 'Resolved',
                  onTap: () {
                    setState(() => selectedFilter = 'Resolved');
                    _filterTickets();
                  },
                ),
                const SizedBox(width: 8),
                _FilterChip(
                  label: 'Ditutup',
                  isSelected: selectedFilter == 'Closed',
                  onTap: () {
                    setState(() => selectedFilter = 'Closed');
                    _filterTickets();
                  },
                ),
              ],
            ),
          ),
          const SizedBox(height: 12),

          // Tickets List
          Expanded(
            child: filteredTickets.isEmpty
                ? Center(
                    child: Column(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        Icon(
                          Icons.search_off,
                          size: 48,
                          color: AppColors.textTertiary.withOpacity(0.5),
                        ),
                        const SizedBox(height: 16),
                        Text(
                          'Tidak ada tiket',
                          style: TextStyle(
                            fontSize: 16,
                            color: AppColors.textSecondary,
                            fontWeight: FontWeight.w500,
                          ),
                        ),
                      ],
                    ),
                  )
                : ListView.builder(
                    padding: const EdgeInsets.only(bottom: 16),
                    itemCount: filteredTickets.length,
                    itemBuilder: (context, index) {
                      final ticket = filteredTickets[index];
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
                    },
                  ),
          ),
        ],
      ),
    );
  }
}

class _FilterChip extends StatelessWidget {
  final String label;
  final bool isSelected;
  final VoidCallback onTap;

  const _FilterChip({
    required this.label,
    required this.isSelected,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return FilterChip(
      label: Text(label),
      selected: isSelected,
      onSelected: (_) => onTap(),
      backgroundColor: AppColors.surface,
      selectedColor: AppColors.primary.withOpacity(0.2),
      side: BorderSide(
        color: isSelected ? AppColors.primary : AppColors.border,
      ),
      labelStyle: TextStyle(
        color: isSelected ? AppColors.primary : AppColors.textSecondary,
        fontWeight: isSelected ? FontWeight.w600 : FontWeight.w500,
      ),
    );
  }
}