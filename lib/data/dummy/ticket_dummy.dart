import '../models/ticket_model.dart';

List<Ticket> tickets = [
  Ticket(
    id: "TKT-001",
    title: "Printer tidak berfungsi",
    description: "Printer di ruangan IT tidak bisa mencetak dokumen. Error message: Connection Lost",
    status: "Open",
    category: "Hardware",
    priority: "High",
    assignee: "Diatul Haqi",
    reporter: "John Doe",
    createdAt: DateTime.now().subtract(const Duration(days: 3)),
    updatedAt: DateTime.now().subtract(const Duration(days: 1)),
    dueDate: DateTime.now().add(const Duration(days: 2)),
    comments: [
      Comment(
        id: "C001",
        author: "Diatul Haqi",
        content: "Sedang melakukan diagnostik perangkat keras",
        timestamp: DateTime.now().subtract(const Duration(hours: 2)),
        userRole: "Helpdesk",
      ),
    ],
    attachments: [],
  ),
  Ticket(
    id: "TKT-002",
    title: "WiFi tidak connect",
    description: "Tidak bisa akses internet di area meeting room B. Connection drops frequently",
    status: "In Progress",
    category: "Network",
    priority: "Medium",
    assignee: "Diatul Haqi",
    reporter: "Jane Smith",
    createdAt: DateTime.now().subtract(const Duration(days: 2)),
    updatedAt: DateTime.now(),
    dueDate: DateTime.now().add(const Duration(days: 1)),
    comments: [
      Comment(
        id: "C002",
        author: "Diatul Haqi",
        content: "Sudah cek router, sedang update firmware",
        timestamp: DateTime.now().subtract(const Duration(hours: 1)),
        userRole: "Helpdesk",
      ),
      Comment(
        id: "C003",
        author: "Jane Smith",
        content: "Terima kasih, sudah coba masih disconnect",
        timestamp: DateTime.now().subtract(const Duration(minutes: 30)),
        userRole: "User",
      ),
    ],
    attachments: ["error_screenshot.jpg"],
  ),
  Ticket(
    id: "TKT-003",
    title: "Keyboard error",
    description: "Tombol F1 dan Delete tidak berfungsi dengan baik",
    status: "Resolved",
    category: "Hardware",
    priority: "Low",
    assignee: "Diatul Haqi",
    reporter: "Bob Johnson",
    createdAt: DateTime.now().subtract(const Duration(days: 5)),
    updatedAt: DateTime.now().subtract(const Duration(hours: 12)),
    dueDate: DateTime.now().subtract(const Duration(days: 1)),
    resolution: "Keyboard diganti dengan yang baru",
    comments: [
      Comment(
        id: "C004",
        author: "Diatul Haqi",
        content: "Keyboard sudah diganti",
        timestamp: DateTime.now().subtract(const Duration(hours: 12)),
        userRole: "Helpdesk",
      ),
    ],
    attachments: [],
  ),
  Ticket(
    id: "TKT-004",
    title: "Monitor berkedip-kedip",
    description: "Monitor kepala bagian finance sering flicker. Suspect kabel sudah rusak",
    status: "Closed",
    category: "Hardware",
    priority: "Medium",
    assignee: "Diatul Haqi",
    reporter: "Alice Williams",
    createdAt: DateTime.now().subtract(const Duration(days: 7)),
    updatedAt: DateTime.now().subtract(const Duration(days: 2)),
    dueDate: DateTime.now().subtract(const Duration(days: 3)),
    resolution: "Monitor diganti, kabel VGA sudah rusak",
    comments: [],
    attachments: [],
  ),
  Ticket(
    id: "TKT-005",
    title: "Software lisensi expired",
    description: "Adobe Creative Suite lisensi sudah expired. Butuh renewal untuk team design",
    status: "In Progress",
    category: "Software",
    priority: "High",
    assignee: "Admin",
    reporter: "Design Team",
    createdAt: DateTime.now().subtract(const Duration(days: 1)),
    updatedAt: DateTime.now(),
    dueDate: DateTime.now().add(const Duration(hours: 12)),
    comments: [
      Comment(
        id: "C005",
        author: "Admin",
        content: "Sudah request lisensi ke vendor, sedang proses approval",
        timestamp: DateTime.now().subtract(const Duration(minutes: 15)),
        userRole: "Admin",
      ),
    ],
    attachments: ["license_request_form.pdf"],
  ),
  Ticket(
    id: "TKT-006",
    title: "Email tidak bisa diterima",
    description: "Email masuk dari luar tidak terima dengan sempurna. Spam filter agresif",
    status: "Open",
    category: "Email/Communication",
    priority: "Critical",
    assignee: "Diatul Haqi",
    reporter: "Marketing Department",
    createdAt: DateTime.now(),
    updatedAt: DateTime.now(),
    dueDate: DateTime.now().add(const Duration(hours: 2)),
    comments: [],
    attachments: ["email_log.txt"],
  ),
  Ticket(
    id: "TKT-007",
    title: "Laptop tidak mau startup",
    description: "Laptop sering hang saat startup. Loading lama dan perlu force shutdown",
    status: "Open",
    category: "Hardware",
    priority: "High",
    assignee: "",
    reporter: "Michael Brown",
    createdAt: DateTime.now().subtract(const Duration(hours: 6)),
    updatedAt: DateTime.now().subtract(const Duration(hours: 6)),
    dueDate: DateTime.now().add(const Duration(days: 1)),
    comments: [],
    attachments: [],
  ),
  Ticket(
    id: "TKT-008",
    title: "Access control card tidak bekerja",
    description: "Kartu akses kantor tidak bisa membuka pintu server room",
    status: "Resolved",
    category: "Security",
    priority: "Critical",
    assignee: "Diatul Haqi",
    reporter: "Security Team",
    createdAt: DateTime.now().subtract(const Duration(days: 4)),
    updatedAt: DateTime.now().subtract(const Duration(hours: 18)),
    dueDate: DateTime.now().subtract(const Duration(hours: 6)),
    resolution: "Kartu direset dan di-update di sistem",
    comments: [
      Comment(
        id: "C008",
        author: "Diatul Haqi",
        content: "Access card sudah diupdate dan tested",
        timestamp: DateTime.now().subtract(const Duration(hours: 18)),
        userRole: "Helpdesk",
      ),
    ],
    attachments: [],
  ),
  Ticket(
    id: "TKT-009",
    title: "Database connection timeout",
    description: "Aplikasi sering timeout saat connect ke database server",
    status: "In Progress",
    category: "Software/Database",
    priority: "Critical",
    assignee: "Diatul Haqi",
    reporter: "Development Team",
    createdAt: DateTime.now().subtract(const Duration(days: 2, hours: 3)),
    updatedAt: DateTime.now().subtract(const Duration(hours: 4)),
    dueDate: DateTime.now().add(const Duration(hours: 8)),
    comments: [
      Comment(
        id: "C009",
        author: "Diatul Haqi",
        content: "Checking database server load dan network connectivity",
        timestamp: DateTime.now().subtract(const Duration(hours: 4)),
        userRole: "Helpdesk",
      ),
    ],
    attachments: ["db_logs.zip"],
  ),
  Ticket(
    id: "TKT-010",
    title: "Proyektor tidak menampilkan gambar",
    description: "Proyektor di ruang meeting sudah install tapi tidak ada output",
    status: "Open",
    category: "Hardware",
    priority: "Medium",
    assignee: "",
    reporter: "Facilities",
    createdAt: DateTime.now().subtract(const Duration(hours: 4)),
    updatedAt: DateTime.now().subtract(const Duration(hours: 4)),
    dueDate: DateTime.now().add(const Duration(days: 2)),
    comments: [],
    attachments: [],
  ),
];

// Dummy users
List<User> users = [
  User(
    id: "U001",
    name: "John Doe",
    email: "john.doe@company.com",
    role: "User",
    department: "IT",
  ),
  User(
    id: "U002",
    name: "Diatul Haqi",
    email: "diatul.haqi@company.com",
    role: "Helpdesk",
    department: "IT Support",
  ),
  User(
    id: "U003",
    name: "Jane Smith",
    email: "jane.smith@company.com",
    role: "User",
    department: "Operations",
  ),
  User(
    id: "U004",
    name: "Admin",
    email: "admin@company.com",
    role: "Admin",
    department: "Management",
  ),
];

// Dashboard statistics
Map<String, int> getTicketStats() {
  return {
    "total": tickets.length,
    "open": tickets.where((t) => t.status == "Open").length,
    "inProgress": tickets.where((t) => t.status == "In Progress").length,
    "resolved": tickets.where((t) => t.status == "Resolved").length,
    "closed": tickets.where((t) => t.status == "Closed").length,
  };
}

Map<String, int> getCategoryStats() {
  final stats = <String, int>{};
  for (var ticket in tickets) {
    stats[ticket.category] = (stats[ticket.category] ?? 0) + 1;
  }
  return stats;
}

Map<String, int> getPriorityStats() {
  return {
    "Critical": tickets.where((t) => t.priority == "Critical").length,
    "High": tickets.where((t) => t.priority == "High").length,
    "Medium": tickets.where((t) => t.priority == "Medium").length,
    "Low": tickets.where((t) => t.priority == "Low").length,
  };
}