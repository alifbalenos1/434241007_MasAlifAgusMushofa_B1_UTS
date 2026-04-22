import 'package:flutter/material.dart';
import '../../core/theme/app_theme.dart';
import '../../data/models/ticket_model.dart';

class CreateTicketScreen extends StatefulWidget {
  const CreateTicketScreen({super.key});

  @override
  State<CreateTicketScreen> createState() => _CreateTicketScreenState();
}

class _CreateTicketScreenState extends State<CreateTicketScreen> {
  final titleController = TextEditingController();
  final descriptionController = TextEditingController();
  final attachmentController = TextEditingController();

  String selectedCategory = 'Hardware';
  String selectedPriority = 'Medium';
  List<String> attachments = [];

  final List<String> categories = [
    'Hardware',
    'Software',
    'Network',
    'Email/Communication',
    'Security',
    'Database',
    'Other',
  ];

  final List<String> priorities = ['Low', 'Medium', 'High', 'Critical'];

  @override
  void dispose() {
    titleController.dispose();
    descriptionController.dispose();
    attachmentController.dispose();
    super.dispose();
  }

  void _showAttachmentOptions() {
    showModalBottomSheet(
      context: context,
      builder: (context) => Container(
        padding: const EdgeInsets.all(16),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            ListTile(
              leading: const Icon(Icons.camera_alt),
              title: const Text('Ambil Foto'),
              onTap: () {
                Navigator.pop(context);
                // Simulate attachment
                setState(() {
                  attachments.add('photo_${attachments.length + 1}.jpg');
                });
                ScaffoldMessenger.of(context).showSnackBar(
                  const SnackBar(content: Text('Foto ditambahkan')),
                );
              },
            ),
            ListTile(
              leading: const Icon(Icons.image),
              title: const Text('Pilih dari Galeri'),
              onTap: () {
                Navigator.pop(context);
                setState(() {
                  attachments.add('image_${attachments.length + 1}.jpg');
                });
                ScaffoldMessenger.of(context).showSnackBar(
                  const SnackBar(content: Text('Gambar ditambahkan')),
                );
              },
            ),
            ListTile(
              leading: const Icon(Icons.insert_drive_file),
              title: const Text('Pilih File'),
              onTap: () {
                Navigator.pop(context);
                setState(() {
                  attachments.add('file_${attachments.length + 1}.pdf');
                });
                ScaffoldMessenger.of(context).showSnackBar(
                  const SnackBar(content: Text('File ditambahkan')),
                );
              },
            ),
          ],
        ),
      ),
    );
  }

  void _submitTicket() {
    if (titleController.text.isEmpty || descriptionController.text.isEmpty) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('Judul dan deskripsi harus diisi')),
      );
      return;
    }

    // Create new ticket (not used in demo, but shows how to create)
    Ticket(
      id: "TKT-${DateTime.now().millisecondsSinceEpoch}",
      title: titleController.text,
      description: descriptionController.text,
      status: "Open",
      category: selectedCategory,
      priority: selectedPriority,
      assignee: "",
      reporter: "John Doe",
      createdAt: DateTime.now(),
      updatedAt: DateTime.now(),
      attachments: attachments,
    );

    // Show success message
    ScaffoldMessenger.of(context).showSnackBar(
      const SnackBar(
        content: Text('Tiket berhasil dibuat'),
        duration: Duration(seconds: 2),
      ),
    );

    // Reset form
    titleController.clear();
    descriptionController.clear();
    attachmentController.clear();
    setState(() {
      attachments.clear();
      selectedCategory = 'Hardware';
      selectedPriority = 'Medium';
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.bg,
      appBar: AppBar(
        title: const Text('Buat Tiket'),
        elevation: 0.5,
      ),
      body: SingleChildScrollView(
        child: Padding(
          padding: const EdgeInsets.all(16),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              // Title Field
              const Text(
                'Judul Tiket',
                style: TextStyle(
                  fontSize: 14,
                  fontWeight: FontWeight.w600,
                  color: AppColors.textPrimary,
                ),
              ),
              const SizedBox(height: 8),
              TextFormField(
                controller: titleController,
                decoration: const InputDecoration(
                  hintText: 'Contoh: Printer tidak berfungsi',
                ),
                maxLines: 1,
              ),
              const SizedBox(height: 20),

              // Description Field
              const Text(
                'Deskripsi Masalah',
                style: TextStyle(
                  fontSize: 14,
                  fontWeight: FontWeight.w600,
                  color: AppColors.textPrimary,
                ),
              ),
              const SizedBox(height: 8),
              TextFormField(
                controller: descriptionController,
                decoration: const InputDecoration(
                  hintText: 'Jelaskan masalah yang Anda alami...',
                ),
                maxLines: 4,
              ),
              const SizedBox(height: 20),

              // Category Selection
              const Text(
                'Kategori',
                style: TextStyle(
                  fontSize: 14,
                  fontWeight: FontWeight.w600,
                  color: AppColors.textPrimary,
                ),
              ),
              const SizedBox(height: 8),
              Container(
                padding: const EdgeInsets.symmetric(horizontal: 12),
                decoration: BoxDecoration(
                  color: AppColors.bgSecondary,
                  borderRadius: BorderRadius.circular(12),
                  border: Border.all(color: AppColors.border),
                ),
                child: DropdownButton<String>(
                  value: selectedCategory,
                  isExpanded: true,
                  underline: const SizedBox(),
                  items: categories.map((category) {
                    return DropdownMenuItem(
                      value: category,
                      child: Text(category),
                    );
                  }).toList(),
                  onChanged: (value) {
                    if (value != null) {
                      setState(() => selectedCategory = value);
                    }
                  },
                ),
              ),
              const SizedBox(height: 20),

              // Priority Selection
              const Text(
                'Prioritas',
                style: TextStyle(
                  fontSize: 14,
                  fontWeight: FontWeight.w600,
                  color: AppColors.textPrimary,
                ),
              ),
              const SizedBox(height: 8),
              Wrap(
                spacing: 8,
                children: priorities.map((priority) {
                  final isSelected = selectedPriority == priority;
                  return FilterChip(
                    label: Text(priority),
                    selected: isSelected,
                    onSelected: (_) {
                      setState(() => selectedPriority = priority);
                    },
                    backgroundColor: AppColors.surface,
                    selectedColor: _getPriorityColor(priority).withOpacity(0.2),
                    side: BorderSide(
                      color: isSelected ? _getPriorityColor(priority) : AppColors.border,
                    ),
                    labelStyle: TextStyle(
                      color: isSelected ? _getPriorityColor(priority) : AppColors.textSecondary,
                      fontWeight: isSelected ? FontWeight.w600 : FontWeight.w500,
                    ),
                  );
                }).toList(),
              ),
              const SizedBox(height: 20),

              // Attachments
              const Text(
                'Lampiran (Opsional)',
                style: TextStyle(
                  fontSize: 14,
                  fontWeight: FontWeight.w600,
                  color: AppColors.textPrimary,
                ),
              ),
              const SizedBox(height: 8),
              OutlinedButton.icon(
                onPressed: _showAttachmentOptions,
                icon: const Icon(Icons.attach_file),
                label: const Text('Tambah Lampiran'),
              ),
              const SizedBox(height: 12),

              // Attachments List
              if (attachments.isNotEmpty)
                Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    const Text(
                      'File yang ditambahkan:',
                      style: TextStyle(
                        fontSize: 12,
                        color: AppColors.textTertiary,
                      ),
                    ),
                    const SizedBox(height: 8),
                    ...attachments.asMap().entries.map((entry) {
                      final index = entry.key;
                      final filename = entry.value;
                      return Padding(
                        padding: const EdgeInsets.only(bottom: 8),
                        child: Row(
                          children: [
                            Icon(
                              _getFileIcon(filename),
                              color: AppColors.primary,
                              size: 20,
                            ),
                            const SizedBox(width: 8),
                            Expanded(
                              child: Text(
                                filename,
                                style: const TextStyle(
                                  fontSize: 12,
                                  color: AppColors.textSecondary,
                                ),
                              ),
                            ),
                            IconButton(
                              icon: const Icon(Icons.close),
                              iconSize: 16,
                              onPressed: () {
                                setState(() => attachments.removeAt(index));
                              },
                            ),
                          ],
                        ),
                      );
                    }).toList(),
                    const SizedBox(height: 16),
                  ],
                ),

              // Submit Button
              SizedBox(
                width: double.infinity,
                height: 50,
                child: ElevatedButton(
                  onPressed: _submitTicket,
                  child: const Text(
                    'Buat Tiket',
                    style: TextStyle(
                      fontSize: 16,
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                ),
              ),
              const SizedBox(height: 16),
            ],
          ),
        ),
      ),
    );
  }

  Color _getPriorityColor(String priority) {
    switch (priority) {
      case 'Critical':
        return AppColors.priorityCritical;
      case 'High':
        return AppColors.priorityHigh;
      case 'Medium':
        return AppColors.priorityMedium;
      case 'Low':
        return AppColors.priorityLow;
      default:
        return AppColors.textSecondary;
    }
  }

  IconData _getFileIcon(String filename) {
    if (filename.endsWith('.jpg') || filename.endsWith('.png')) {
      return Icons.image;
    } else if (filename.endsWith('.pdf')) {
      return Icons.picture_as_pdf;
    } else {
      return Icons.insert_drive_file;
    }
  }
}