import 'package:flutter/material.dart';
import 'admin_login.dart';
import 'admin_report_detail.dart';
import 'admin_report_model.dart';

class AdminDashboardPage extends StatefulWidget {
  const AdminDashboardPage({super.key});

  @override
  State<AdminDashboardPage> createState() => _AdminDashboardPageState();
}

class _AdminDashboardPageState extends State<AdminDashboardPage> {
  final _searchController = TextEditingController();
  late List<AdminReport> _reports;
  String _statusFilter = 'all';
  String _priorityFilter = 'all';

  @override
  void initState() {
    super.initState();
    _reports = AdminReport.sampleReports();
  }

  @override
  void dispose() {
    _searchController.dispose();
    super.dispose();
  }

  List<AdminReport> get _filteredReports {
    final query = _searchController.text.trim().toLowerCase();
    return _reports.where((r) {
      final matchesSearch = query.isEmpty ||
          r.title.toLowerCase().contains(query) ||
          r.location.toLowerCase().contains(query) ||
          r.id.toLowerCase().contains(query);
      final matchesStatus = _statusFilter == 'all' || r.status == _statusFilter;
      final matchesPriority =
          _priorityFilter == 'all' || r.priority == _priorityFilter;
      return matchesSearch && matchesStatus && matchesPriority;
    }).toList();
  }

  Color _statusColor(String status) {
    switch (status) {
      case 'resolved':
        return Colors.green;
      case 'in_progress':
        return Colors.orange;
      default:
        return Colors.redAccent;
    }
  }

  void _logout() {
    // When Member 4's AuthService logout is ready, call it here before navigating.
    Navigator.pushReplacement(
      context,
      MaterialPageRoute(builder: (_) => const AdminLoginPage()),
    );
  }

  @override
  Widget build(BuildContext context) {
    final total = _reports.length;
    final pending = _reports.where((r) => r.status == 'pending').length;
    final inProgress = _reports.where((r) => r.status == 'in_progress').length;
    final resolved = _reports.where((r) => r.status == 'resolved').length;
    final completionRate = total == 0 ? 0.0 : (resolved / total) * 100;
    final filtered = _filteredReports;

    return Scaffold(
      appBar: AppBar(
        title: const Text('CampusFix Admin Dashboard'),
        actions: [
          IconButton(
            icon: const Icon(Icons.logout),
            tooltip: 'Log out',
            onPressed: _logout,
          ),
        ],
      ),
      body: ListView(
        padding: const EdgeInsets.all(16),
        children: [
          Wrap(
            spacing: 12,
            runSpacing: 12,
            children: [
              _StatCard(label: 'Total', value: '$total', color: Colors.blue),
              _StatCard(
                label: 'Pending',
                value: '$pending',
                color: Colors.redAccent,
              ),
              _StatCard(
                label: 'In Progress',
                value: '$inProgress',
                color: Colors.orange,
              ),
              _StatCard(
                label: 'Resolved',
                value: '$resolved',
                color: Colors.green,
              ),
              _StatCard(
                label: 'Completion',
                value: '${completionRate.toStringAsFixed(1)}%',
                color: Colors.teal,
              ),
            ],
          ),
          const SizedBox(height: 20),
          TextField(
            controller: _searchController,
            onChanged: (_) => setState(() {}),
            decoration: const InputDecoration(
              prefixIcon: Icon(Icons.search),
              hintText: 'Search by title, location, or ID...',
              border: OutlineInputBorder(),
            ),
          ),
          const SizedBox(height: 12),
          Row(
            children: [
              Expanded(
                child: DropdownButtonFormField<String>(
                  value: _statusFilter,
                  decoration: const InputDecoration(
                    labelText: 'Status',
                    border: OutlineInputBorder(),
                  ),
                  items: const [
                    DropdownMenuItem(value: 'all', child: Text('All')),
                    DropdownMenuItem(value: 'pending', child: Text('Pending')),
                    DropdownMenuItem(
                      value: 'in_progress',
                      child: Text('In Progress'),
                    ),
                    DropdownMenuItem(
                      value: 'resolved',
                      child: Text('Resolved'),
                    ),
                  ],
                  onChanged: (v) {
                    if (v != null) setState(() => _statusFilter = v);
                  },
                ),
              ),
              const SizedBox(width: 12),
              Expanded(
                child: DropdownButtonFormField<String>(
                  value: _priorityFilter,
                  decoration: const InputDecoration(
                    labelText: 'Priority',
                    border: OutlineInputBorder(),
                  ),
                  items: const [
                    DropdownMenuItem(value: 'all', child: Text('All')),
                    DropdownMenuItem(value: 'low', child: Text('Low')),
                    DropdownMenuItem(value: 'normal', child: Text('Normal')),
                    DropdownMenuItem(value: 'high', child: Text('High')),
                  ],
                  onChanged: (v) {
                    if (v != null) setState(() => _priorityFilter = v);
                  },
                ),
              ),
            ],
          ),
          const SizedBox(height: 16),
          Text(
            'Submitted Reports (${filtered.length})',
            style: Theme.of(context).textTheme.titleMedium,
          ),
          const SizedBox(height: 8),
          if (filtered.isEmpty)
            const Padding(
              padding: EdgeInsets.all(24),
              child: Center(child: Text('No matching reports found.')),
            )
          else
            ...filtered.map(
                  (report) => Card(
                margin: const EdgeInsets.only(bottom: 10),
                child: ListTile(
                  title: Text(report.title),
                  subtitle: Text(
                    '${report.id} • ${report.location}\nPriority: ${formatPriorityLabel(report.priority)}',
                  ),
                  isThreeLine: true,
                  trailing: Chip(
                    label: Text(
                      formatStatusLabel(report.status),
                      style: const TextStyle(color: Colors.white, fontSize: 12),
                    ),
                    backgroundColor: _statusColor(report.status),
                  ),
                  onTap: () {
                    Navigator.push(
                      context,
                      MaterialPageRoute(
                        builder: (_) => AdminReportDetailPage(
                          report: report,
                          onUpdate: (_) => setState(() {}),
                          onDelete: (id) {
                            setState(() {
                              _reports.removeWhere((r) => r.id == id);
                            });
                          },
                        ),
                      ),
                    );
                  },
                ),
              ),
            ),
        ],
      ),
    );
  }
}

class _StatCard extends StatelessWidget {
  final String label;
  final String value;
  final Color color;

  const _StatCard({
    required this.label,
    required this.value,
    required this.color,
  });

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      width: 140,
      child: Card(
        child: Padding(
          padding: const EdgeInsets.all(12),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(label, style: Theme.of(context).textTheme.bodySmall),
              const SizedBox(height: 4),
              Text(
                value,
                style: Theme.of(context).textTheme.headlineSmall?.copyWith(
                  color: color,
                  fontWeight: FontWeight.bold,
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
