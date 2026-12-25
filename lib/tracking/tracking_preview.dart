import 'package:material_ui/material_ui.dart';
import '../services/supabase_service.dart';
import 'report_history.dart';
import 'calculation_result.dart';
import 'notifications.dart';
Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await SupabaseService.initialize();
  runApp(const TrackingPreviewApp());
}
class TrackingPreviewApp extends StatelessWidget {
  const TrackingPreviewApp({super.key});
  @override
  Widget build(BuildContext context) {
    return const MaterialApp(
      debugShowCheckedModeBanner: false,
      home: TrackingPreviewPage(),
    );
  }
}
class TrackingPreviewPage extends StatelessWidget {
  const TrackingPreviewPage({super.key});
  Widget menuCard(
      BuildContext context,
      String title,
      String subtitle,
      IconData icon,
      Widget page,
      ) {
    return Card(
      margin: const EdgeInsets.only(bottom: 16),
      child: ListTile(
        contentPadding: const EdgeInsets.all(20),
        leading: Icon(
          icon,
          size: 32,
          color: const Color(0xFF153B50),
        ),
        title: Text(
          title,
          style: const TextStyle(
            fontWeight: FontWeight.bold,
          ),
        ),
        subtitle: Text(subtitle),
        trailing: const Icon(Icons.chevron_right),
        onTap: () {
          Navigator.push(
            context,
            MaterialPageRoute(
              builder: (context) => page,
            ),
          );
        },
      ),
    );
  }
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF5F7FA),
      appBar: AppBar(
        title: const Text('CampusFix'),
        backgroundColor: const Color(0xFF153B50),
        foregroundColor: Colors.white,
      ),
      body: ListView(
        padding: const EdgeInsets.all(20),
        children: [
          const Text(
            'Tracking & Reports',
            style: TextStyle(
              fontSize: 26,
              fontWeight: FontWeight.bold,
              color: Color(0xFF153B50),
            ),
          ),
          const SizedBox(height: 8),
          const Text(
            'Track and monitor your campus maintenance reports.',
          ),
          const SizedBox(height: 24),
          menuCard(
            context,
            'My Reports',
            'View report history and status',
            Icons.assignment,
            const ReportHistoryPage(),
          ),
          menuCard(
            context,
            'Report Statistics',
            'View report completion rate',
            Icons.bar_chart,
            const CalculationResultPage(),
          ),
          menuCard(
            context,
            'Notifications',
            'View your latest report updates',
            Icons.notifications,
            const NotificationsPage(),
          ),
        ],
      ),
    );
  }
}