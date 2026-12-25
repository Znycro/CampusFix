import 'package:material_ui/material_ui.dart';
import '../services/database_service.dart';
class ReportHistoryPage extends StatefulWidget {
  const ReportHistoryPage({super.key});
  @override
  State<ReportHistoryPage> createState() =>
      _ReportHistoryPageState();
}
class _ReportHistoryPageState extends State<ReportHistoryPage> {
  late Future<List<Map<String, dynamic>>> _reports;
  String _filter = 'All';
  @override
  void initState() {
    super.initState();
    _reports = loadReports();
  }
  Future<List<Map<String, dynamic>>> loadReports() async {
    final reports = await DatabaseService.getMyReports();
    return List<Map<String, dynamic>>.from(reports);
  }
  void refreshReports() {
    setState(() {
      _reports = loadReports();
    });
  }
  Color statusColor(String status) {
    switch (status) {
      case 'resolved':
        return Colors.green;
      case 'in_progress':
        return Colors.orange;
      default:
        return Colors.red;
    }
  }
  String statusLabel(String status) {
    switch (status) {
      case 'resolved':
        return 'Resolved';
      case 'in_progress':
        return 'In Progress';
      case 'pending':
        return 'Pending';
      default:
        return status;
    }
  }
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF5F7FA),
      appBar: AppBar(
        title: const Text('My Reports'),
        backgroundColor: const Color(0xFF153B50),
        foregroundColor: Colors.white,
        actions: [
          IconButton(
            onPressed: refreshReports,
            icon: const Icon(Icons.refresh),
          ),
        ],
      ),
      body: Column(
        children: [
          Padding(
            padding: const EdgeInsets.all(16),
            child: Wrap(
              spacing: 8,
              children: ['All', 'Open', 'Resolved']
                  .map((filter) {
                return ChoiceChip(
                  label: Text(filter),
                  selected: _filter == filter,
                  onSelected: (_) {
                    setState(() {
                      _filter = filter;
                    });
                  },
                );
              }).toList(),
            ),
          ),
          Expanded(
            child: FutureBuilder<List<Map<String, dynamic>>>(
              future: _reports,
              builder: (context, snapshot) {
                if (snapshot.connectionState ==
                    ConnectionState.waiting) {
                  return const Center(
                    child: CircularProgressIndicator(),
                  );
                }
                if (snapshot.hasError) {
                  return Center(
                    child: Column(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        const Text('Unable to load reports.'),
                        TextButton(
                          onPressed: refreshReports,
                          child: const Text('Try Again'),
                        ),
                      ],
                    ),
                  );
                }
                final reports = (snapshot.data ?? [])
                    .where((report) {
                  final status = report['status'];
                  if (_filter == 'Resolved') {
                    return status == 'resolved';
                  }
                  if (_filter == 'Open') {
                    return status != 'resolved';
                  }
                  return true;
                }).toList();
                if (reports.isEmpty) {
                  return const Center(
                    child: Text('No reports found.'),
                  );
                }
                return ListView.builder(
                  padding: const EdgeInsets.all(16),
                  itemCount: reports.length,
                  itemBuilder: (context, index) {
                    final report = reports[index];
                    final status =
                        report['status']?.toString() ?? 'pending';
                    return Card(
                      margin: const EdgeInsets.only(bottom: 12),
                      child: ListTile(
                        contentPadding: const EdgeInsets.all(16),
                        leading: const Icon(
                          Icons.build_circle,
                          size: 36,
                          color: Color(0xFF153B50),
                        ),
                        title: Text(
                          report['title']?.toString() ?? 'Report',
                          style: const TextStyle(
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                        subtitle: Text(
                          report['location']?.toString() ?? '-',
                        ),
                        trailing: Text(
                          statusLabel(status),
                          style: TextStyle(
                            color: statusColor(status),
                            fontWeight: FontWeight.bold,
                          ),
                        ),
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
