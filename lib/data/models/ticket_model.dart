class Ticket {
  final String id;
  final String title;
  final String description;
  final String status; // Open, In Progress, Resolved, Closed
  final String category;
  final String priority; // Low, Medium, High, Critical
  final String assignee;
  final String reporter;
  final DateTime createdAt;
  final DateTime updatedAt;
  final DateTime? dueDate;
  final List<Comment> comments;
  final List<String> attachments;
  final String? resolution;

  Ticket({
    required this.id,
    required this.title,
    required this.description,
    required this.status,
    required this.category,
    required this.priority,
    required this.assignee,
    required this.reporter,
    required this.createdAt,
    required this.updatedAt,
    this.dueDate,
    this.comments = const [],
    this.attachments = const [],
    this.resolution,
  });
}

class Comment {
  final String id;
  final String author;
  final String content;
  final DateTime timestamp;
  final String userRole; // User, Helpdesk, Admin

  Comment({
    required this.id,
    required this.author,
    required this.content,
    required this.timestamp,
    required this.userRole,
  });
}

class User {
  final String id;
  final String name;
  final String email;
  final String role; // User, Helpdesk, Admin
  final String? avatar;
  final String? department;

  User({
    required this.id,
    required this.name,
    required this.email,
    required this.role,
    this.avatar,
    this.department,
  });
}