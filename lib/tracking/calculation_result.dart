import 'package:material_ui/material_ui.dart';
import '../services/database_service.dart';
class CalculationResultPage extends StatefulWidget {
  const CalculationResultPage({super.key});
  @override
  State<CalculationResultPage> createState() =>
      _CalculationResultPageState();
}
class _CalculationResultPageState
    extends State<CalculationResultPage> {
  late Future<List<Map<String, dynamic>>> _reports;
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
  Widget summaryCard(
      String title,
      int count,
      IconData icon,
      Color color,
      ) {
    return Card(
      child: ListTile(
        contentPadding: const EdgeInsets.all(16),
        leading: Icon(icon, color: color, size: 32),
        title: Text(title),
        trailing: Text(
          count.toString(),
          style: TextStyle(
            fontSize: 24,
            fontWeight: FontWeight.bold,
            color: color,
          ),
        ),
      ),
    );
  }
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF5F7FA),
      appBar: AppBar(
        title: const Text('Report Statistics'),
        backgroundColor: const Color(0xFF153B50),
        foregroundColor: Colors.white,
        actions: [
          IconButton(
            onPressed: refreshReports,
            icon: const Icon(Icons.refresh),
          ),
        ],
      ),
      body: FutureBuilder<List<Map<String, dynamic>>>(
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
              child: TextButton(
                onPressed: refreshReports,
                child: const Text('Unable to load. Try again'),
              ),
            );
          }
          final reports = snapshot.data ?? [];
          final total = reports.length;
          final resolved = reports.where(
                (report) => report['status'] == 'resolved',
          ).length;
          final pending = reports.where(
                (report) => report['status'] == 'pending',
          ).length;
          final inProgress = reports.where(
                (report) => report['status'] == 'in_progress',
          ).length;
          final double completionRate =
          total == 0 ? 0.0 : resolved / total * 100;
          return ListView(
            padding: const EdgeInsets.all(16),
            children: [
              Card(
                child: Padding(
                  padding: const EdgeInsets.all(24),
                  child: Column(
                    children: [
                      const Text(
                        'Completion Rate',
                        style: TextStyle(
                          fontSize: 20,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                      const SizedBox(height: 24),
                      SizedBox(
                        width: 150,
                        height: 150,
                        child: Stack(
                          alignment: Alignment.center,
                          children: [
                            SizedBox(
                              width: 150,
                              height: 150,
                              child: CircularProgressIndicator(
                                value: completionRate / 100,
                                strokeWidth: 12,
                                backgroundColor: Colors.grey.shade200,
                                color: Colors.green,
                              ),
                            ),
                            Column(
                              mainAxisSize: MainAxisSize.min,
                              children: [
                                Text(
                                  '${completionRate.toStringAsFixed(1)}%',
                                  style: const TextStyle(
                                    fontSize: 30,
                                    fontWeight: FontWeight.bold,
                                  ),
                                ),
                                const Text('Completed'),
                              ],
                            ),
                          ],
                        ),
                      ),
                      const SizedBox(height: 24),
                      Text(
                        '$resolved of $total reports resolved',
                        textAlign: TextAlign.center,
                      ),
                    ],
                  ),
                ),
              ),
              const SizedBox(height: 16),
              summaryCard(
                'Total Reports',
                total,
                Icons.assignment,
                Colors.blue,
              ),
              summaryCard(
                'Pending',
                pending,
                Icons.pending_actions,
                Colors.red,
              ),
              summaryCard(
                'In Progress',
                inProgress,
                Icons.build,
                Colors.orange,
              ),
              summaryCard(
                'Resolved',
                resolved,
                Icons.check_circle,
                Colors.green,
              ),
              const SizedBox(height: 16),
              Card(
                child: Padding(
                  padding: const EdgeInsets.all(16),
                  child: Text(
                    total == 0
                        ? 'No reports submitted yet.'
                        : 'Calculation: ($resolved / $total) x 100'
                        ' = ${completionRate.toStringAsFixed(1)}%',
                    textAlign: TextAlign.center,
                  ),
                ),
              ),
            ],
          );
        },
      ),
    );
  }
}
