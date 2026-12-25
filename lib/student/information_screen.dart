import 'package:material_ui/material_ui.dart';

class InformationScreen extends StatelessWidget {
  const InformationScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Campus Information'),
        backgroundColor: Colors.blue,
        foregroundColor: Colors.white,
      ),

      body: SingleChildScrollView(
        padding: const EdgeInsets.all(20),

        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [

            // CampusFix Introduction
            const Text(
              'About CampusFix',
              style: TextStyle(
                fontSize: 24,
                fontWeight: FontWeight.bold,
              ),
            ),

            const SizedBox(height: 12),

            const Text(
              'CampusFix is a campus facility reporting application '
              'that allows students to report problems with campus '
              'facilities easily and conveniently.',
              style: TextStyle(fontSize: 16),
            ),

            const SizedBox(height: 25),

            // Purpose
            const Text(
              'Our Purpose',
              style: TextStyle(
                fontSize: 21,
                fontWeight: FontWeight.bold,
              ),
            ),

            const SizedBox(height: 12),

            const Text(
              'CampusFix aims to make campus maintenance easier '
              'by helping students report damaged or faulty facilities. '
              'It helps improve communication between students '
              'and the campus management team.',
              style: TextStyle(fontSize: 16),
            ),

            const SizedBox(height: 25),

            // How It Works
            const Text(
              'How CampusFix Works',
              style: TextStyle(
                fontSize: 21,
                fontWeight: FontWeight.bold,
              ),
            ),

            const SizedBox(height: 12),

            const ListTile(
              leading: Icon(Icons.edit_note, color: Colors.blue),
              title: Text('Submit a Report'),
              subtitle: Text(
                'Students can report campus facility problems.',
              ),
            ),

            const ListTile(
              leading: Icon(Icons.location_on, color: Colors.blue),
              title: Text('Provide Location'),
              subtitle: Text(
                'Students can enter the location of the problem.',
              ),
            ),

            const ListTile(
              leading: Icon(Icons.track_changes, color: Colors.blue),
              title: Text('Track Reports'),
              subtitle: Text(
                'Students can follow the progress of their reports '
                'when tracking is available.',
              ),
            ),

            const SizedBox(height: 25),

            // SDG 11
            Container(
              width: double.infinity,
              padding: const EdgeInsets.all(18),
              decoration: BoxDecoration(
                color: Colors.blue.shade50,
                borderRadius: BorderRadius.circular(12),
              ),

              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: const [

                  Text(
                    'SDG 11',
                    style: TextStyle(
                      fontSize: 23,
                      fontWeight: FontWeight.bold,
                      color: Colors.blue,
                    ),
                  ),

                  SizedBox(height: 10),

                  Text(
                    'Sustainable Cities and Communities',
                    style: TextStyle(
                      fontSize: 18,
                      fontWeight: FontWeight.bold,
                    ),
                  ),

                  SizedBox(height: 10),

                  Text(
                    'CampusFix supports SDG 11 by encouraging '
                    'better campus facilities, safer surroundings '
                    'and a cleaner learning environment. '
                    'It promotes a more sustainable and comfortable '
                    'campus community.',
                    style: TextStyle(fontSize: 16),
                  ),
                ],
              ),
            ),

            const SizedBox(height: 20),

          ],
        ),
      ),
    );
  }
}