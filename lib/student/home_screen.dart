import 'package:flutter/material.dart';
import 'report_screen.dart';
import 'information_screen.dart';

class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF5F7FB),

      // App Bar
      appBar: AppBar(
        backgroundColor: const Color(0xFF1769D2),
        foregroundColor: Colors.white,
        title: const Text(
          "CampusFix",
          style: TextStyle(fontWeight: FontWeight.bold),
        ),
        actions: [
          IconButton(
            icon: const Icon(Icons.notifications_outlined),
            onPressed: () {},
          ),
        ],
      ),

      // Main Body
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(20),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [

            // Welcome Message
            const Text(
              "Hello, Student!",
              style: TextStyle(
                fontSize: 25,
                fontWeight: FontWeight.bold,
              ),
            ),

            const SizedBox(height: 5),

            const Text(
              "Help us make your campus better.",
              style: TextStyle(color: Colors.grey),
            ),

            const SizedBox(height: 25),

            // Report Facility Card
            Container(
              width: double.infinity,
              padding: const EdgeInsets.all(20),
              decoration: BoxDecoration(
                color: const Color(0xFF1769D2),
                borderRadius: BorderRadius.circular(18),
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [

                  const Icon(
                    Icons.report_problem_outlined,
                    color: Colors.white,
                    size: 40,
                  ),

                  const SizedBox(height: 12),

                  const Text(
                    "Found a Facility Problem?",
                    style: TextStyle(
                      color: Colors.white,
                      fontSize: 20,
                      fontWeight: FontWeight.bold,
                    ),
                  ),

                  const SizedBox(height: 8),

                  const Text(
                    "Report damaged or faulty campus facilities.",
                    style: TextStyle(color: Colors.white70),
                  ),

                  const SizedBox(height: 18),

                  ElevatedButton(
                    style: ElevatedButton.styleFrom(
                      backgroundColor: Colors.white,
                      foregroundColor: const Color(0xFF1769D2),
                    ),
                    onPressed: () {
                      Navigator.push(
                        context,
                        MaterialPageRoute(
                          builder: (context) =>
                              const ReportScreen(),
                        ),
                      );
                    },
                    child: const Text("Report Now"),
                  ),
                ],
              ),
            ),

            const SizedBox(height: 25),

            // Campus Information
            const Text(
              "Campus Information",
              style: TextStyle(
                fontSize: 19,
                fontWeight: FontWeight.bold,
              ),
            ),

            const SizedBox(height: 12),

            ListTile(
              tileColor: Colors.white,
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(12),
              ),
              leading: const Icon(
                Icons.info_outline,
                color: Color(0xFF1769D2),
              ),
              title: const Text("Facility Information"),
              subtitle: const Text(
                "Learn about campus facilities",
              ),
              trailing: const Icon(Icons.arrow_forward_ios),
              onTap: () {
                Navigator.push(
                  context,
                  MaterialPageRoute(
                    builder: (context) =>
                        const InformationScreen(),
                  ),
                );
              },
            ),

            const SizedBox(height: 25),

            // Recent Reports
            const Text(
              "My Recent Reports",
              style: TextStyle(
                fontSize: 19,
                fontWeight: FontWeight.bold,
              ),
            ),

            const SizedBox(height: 12),

            Container(
              width: double.infinity,
              padding: const EdgeInsets.all(20),
              decoration: BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.circular(12),
              ),
              child: const Column(
                children: [
                  Icon(
                    Icons.assignment_outlined,
                    size: 40,
                    color: Colors.grey,
                  ),

                  SizedBox(height: 10),

                  Text(
                    "No reports submitted yet",
                    style: TextStyle(color: Colors.grey),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}