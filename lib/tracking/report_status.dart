import 'package:material_ui/material_ui.dart';
import '../services/database_service.dart';
class ReportStatusPage extends StatefulWidget {
  final String reportId;
  const ReportStatusPage({
    super.key,
    required this.reportId,
  });
  @override
  State<ReportStatusPage> createState() =>
      _ReportStatusPageState();
}
class _ReportStatusPageState extends State<ReportStatusPage> {
  late Future<Map<String, dynamic>?> _report;
  @override
  void initState() {
    super.initState();
    _report = loadReport();
  }
  Future<Map<String, dynamic>?> loadReport() async {
    final Object result =
    await DatabaseService.getReportById(widget.reportId);

    if (result is Map) {
      return Map<String, dynamic>.from(result);
    }
    return null;
  }
  void refreshReport() {
    setState(() {
      _report = loadReport();
    });
  }
  String statusLabel(String status) {
    switch (status) {
      case 'pending':
        return 'Pending';
      case 'in_progress':
        return 'In Progress';
      case 'resolved':
        return 'Resolved';
      default:
        return status;
    }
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
  String formatDate(dynamic value) {
    if (value == null) return '-';
    final date = DateTime.tryParse(value.toString());
    return date == null
        ? value.toString()
        : date.toLocal().toString().split('.')[0];
  }
  Widget detailItem(
      IconData icon,
      String label,
      String value,
      ) {
    return ListTile(
      leading: Icon(icon, color: const Color(0xFF153B50)),
      title: Text(label),
      subtitle: Text(value),
    );
  }
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF5F7FA),
      appBar: AppBar(
        title: const Text('Report Details'),
        backgroundColor: const Color(0xFF153B50),
        foregroundColor: Colors.white,
        actions: [
          IconButton(
            onPressed: refreshReport,
            icon: const Icon(Icons.refresh),
          ),
        ],
      ),
      body: FutureBuilder<Map<String, dynamic>?>(
        future: _report,
        builder: (context, snapshot) {
          if (snapshot.connectionState ==
              ConnectionState.waiting) {
            return const Center(
              child: CircularProgressIndicator(),
            );
          }
          if (snapshot.hasError) {
            return Center(
              child: TextButton(
                onPressed: refreshReport,
                child: const Text('Unable to load. Try again'),
              ),
            );
          }
          final report = snapshot.data;
          if (report == null) {
            return const Center(
              child: Text('Report not found.'),
            );
          }
          final status =
              report['status']?.toString() ?? 'pending';
          return ListView(
            padding: const EdgeInsets.all(16),
            children: [
              Card(
                child: Padding(
                  padding: const EdgeInsets.all(24),
                  child: Column(
                    children: [
                      Icon(
                        status == 'resolved'
                            ? Icons.check_circle
                            : Icons.build_circle,
                        color: statusColor(status),
                        size: 64,
                      ),
                      const SizedBox(height: 12),
                      const Text('Current Status'),
                      const SizedBox(height: 8),
                      Text(
                        statusLabel(status),
                        style: TextStyle(
                          fontSize: 24,
                          fontWeight: FontWeight.bold,
                          color: statusColor(status),
                        ),
                      ),
                    ],
                  ),
                ),
              ),
              const SizedBox(height: 16),
              Card(
                child: Column(
                  children: [
                    detailItem(
                      Icons.assignment,
                      'Report Title',
                      report['title']?.toString() ?? '-',
                    ),
                    const Divider(),
                    detailItem(
                      Icons.location_on,
                      'Location',
                      report['location']?.toString() ?? '-',
                    ),
                    const Divider(),
                    detailItem(
                      Icons.description,
                      'Description',
                      report['description']?.toString() ?? '-',
                    ),
                    const Divider(),
                    detailItem(
                      Icons.flag,
                      'Priority',
                      report['priority']?.toString() ?? '-',
                    ),
                    const Divider(),
                    detailItem(
                      Icons.calendar_today,
                      'Submitted Date',
                      formatDate(report['created_at']),
                    ),
                    const Divider(),
                    detailItem(
                      Icons.update,
                      'Last Updated',
                      formatDate(report['updated_at']),
                    ),
                  ],
                ),
              ),
            ],
          );
        },
      ),
    );
  }
}