import 'package:material_ui/material_ui.dart';
import '../services/database_service.dart';
class NotificationsPage extends StatefulWidget {
  const NotificationsPage({super.key});
  @override
  State<NotificationsPage> createState() =>
      _NotificationsPageState();
}
class _NotificationsPageState extends State<NotificationsPage> {
  late Future<List<Map<String, dynamic>>> _notifications;
  @override
  void initState() {
    super.initState();
    _notifications = loadNotifications();
  }
  Future<List<Map<String, dynamic>>> loadNotifications() async {
    final data = await DatabaseService.getNotifications();
    return List<Map<String, dynamic>>.from(data);
  }
  void refreshNotifications() {
    setState(() {
      _notifications = loadNotifications();
    });
  }
  Future<void> markAsRead(String notificationId) async {
    try {
      await DatabaseService.markNotificationAsRead(
        notificationId,
      );
      if (!mounted) return;
      refreshNotifications();
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text('Notification marked as read'),
        ),
      );
    } catch (e) {
      if (!mounted) return;
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text('Unable to update notification'),
        ),
      );
    }
  }
  String formatDate(dynamic value) {
    if (value == null) return '-';
    final date = DateTime.tryParse(value.toString());
    return date == null
        ? value.toString()
        : date.toLocal().toString().split('.')[0];
  }
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF5F7FA),
      appBar: AppBar(
        title: const Text('Notifications'),
        backgroundColor: const Color(0xFF153B50),
        foregroundColor: Colors.white,
        actions: [
          IconButton(
            onPressed: refreshNotifications,
            icon: const Icon(Icons.refresh),
          ),
        ],
      ),
      body: FutureBuilder<List<Map<String, dynamic>>>(
        future: _notifications,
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
                onPressed: refreshNotifications,
                child: const Text('Unable to load. Try again'),
              ),
            );
          }
          final notifications = snapshot.data ?? [];
          if (notifications.isEmpty) {
            return const Center(
              child: Column(
                mainAxisSize: MainAxisSize.min,
                children: [
                  Icon(
                    Icons.notifications_none,
                    size: 70,
                    color: Colors.grey,
                  ),
                  SizedBox(height: 16),
                  Text('No notifications yet'),
                ],
              ),
            );
          }
          return ListView.builder(
            padding: const EdgeInsets.all(16),
            itemCount: notifications.length,
            itemBuilder: (context, index) {
              final notification = notifications[index];
              final isRead =
                  notification['is_read'] == true;
              final notificationId =
              notification['id']?.toString();
              return Card(
                color: isRead
                    ? Colors.white
                    : const Color(0xFFE3F2FD),
                margin: const EdgeInsets.only(bottom: 12),
                child: ListTile(
                  contentPadding: const EdgeInsets.all(16),
                  leading: CircleAvatar(
                    backgroundColor: isRead
                        ? Colors.grey
                        : const Color(0xFF153B50),
                    child: Icon(
                      isRead
                          ? Icons.notifications_none
                          : Icons.notifications_active,
                      color: Colors.white,
                    ),
                  ),
                  title: Text(
                    notification['message']?.toString()
                        ?? 'Report status updated',
                    style: TextStyle(
                      fontWeight: isRead
                          ? FontWeight.normal
                          : FontWeight.bold,
                    ),
                  ),
                  subtitle: Padding(
                    padding: const EdgeInsets.only(top: 8),
                    child: Text(
                      formatDate(notification['created_at']),
                    ),
                  ),
                  trailing: isRead
                      ? const Icon(
                    Icons.check_circle,
                    color: Colors.green,
                  )
                      : const Icon(
                    Icons.circle,
                    color: Colors.blue,
                    size: 12,
                  ),
                  onTap: !isRead && notificationId != null
                      ? () => markAsRead(notificationId)
                      : null,
                ),
              );
            },
          );
        },
      ),
    );
  }
}
