class AdminReport {
  final String id;
  String title;
  String description;
  String location;
  String status; // 'pending', 'in_progress', 'resolved'
  String priority; // 'low', 'normal', 'high'
  final String submittedBy;
  final String createdAt;
  final String? photoUrl;

  AdminReport({
    required this.id,
    required this.title,
    required this.description,
    required this.location,
    required this.status,
    required this.priority,
    required this.submittedBy,
    required this.createdAt,
    this.photoUrl,
  });

  static List<AdminReport> sampleReports() {
    return [
      AdminReport(
        id: 'RPT-1001',
        title: 'Broken AC in Lecture Hall B',
        description:
        'The air conditioning unit near the back row is leaking water and blowing warm air.',
        location: 'Block B, Level 2, LH-B2',
        status: 'pending',
        priority: 'high',
        submittedBy: 'Aiman Hakim',
        createdAt: '2026-12-26 09:15',
        photoUrl: 'https://picsum.photos/seed/ac/600/350',
      ),
      AdminReport(
        id: 'RPT-1002',
        title: 'Flickering hallway lights',
        description:
        'Three ceiling lights outside Lab 4 keep flickering intermittently.',
        location: 'Block A, Level 3',
        status: 'in_progress',
        priority: 'normal',
        submittedBy: 'Nurul Izzah',
        createdAt: '2026-12-25 14:40',
        photoUrl: 'https://picsum.photos/seed/lights/600/350',
      ),
      AdminReport(
        id: 'RPT-1003',
        title: 'Loose handrail on stairwell',
        description:
        'The metal railing on the east stairwell feels loose and needs tightening.',
        location: 'Block C, East Stairwell',
        status: 'resolved',
        priority: 'high',
        submittedBy: 'Daniel Tan',
        createdAt: '2026-12-23 11:05',
      ),
      AdminReport(
        id: 'RPT-1004',
        title: 'Overflowing recycling bin',
        description:
        'The paper recycling bin beside the cafeteria entrance is completely full.',
        location: 'Student Center, Ground Floor',
        status: 'pending',
        priority: 'low',
        submittedBy: 'Farah Nadia',
        createdAt: '2026-12-26 16:20',
      ),
    ];
  }
}

String formatStatusLabel(String status) {
  switch (status) {
    case 'in_progress':
      return 'In Progress';
    case 'resolved':
      return 'Resolved';
    default:
      return 'Pending';
  }
}

String formatPriorityLabel(String priority) {
  switch (priority) {
    case 'high':
      return 'High';
    case 'low':
      return 'Low';
    default:
      return 'Normal';
  }
}
