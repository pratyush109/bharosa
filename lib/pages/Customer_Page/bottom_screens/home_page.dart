
import 'package:material_ui/material_ui.dart';

class HomePage extends StatelessWidget {
  const HomePage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SingleChildScrollView(
        child: Column(
          children: [
            // Blue Header
            Container(
              width: double.infinity,
              height: 280,
              color: const Color(0xFF2455D6),
              child: Padding(
                padding: const EdgeInsets.all(20),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: const [
                        Icon(Icons.menu, color: Colors.white),
                        Icon(
                          Icons.notifications_outlined,
                          color: Colors.white,
                        ),
                      ],
                    ),

                    const SizedBox(height: 25),

                    const Text(
                      'Hello, Aarav!',
                      style: TextStyle(
                        color: Colors.white,
                        fontSize: 22,
                        fontWeight: FontWeight.bold,
                      ),
                    ),

                    const SizedBox(height: 20),

                    TextField(
                      decoration: InputDecoration(
                        hintText: 'Search for services...',
                        prefixIcon: const Icon(Icons.search),
                        filled: true,
                        fillColor: Colors.white,
                        border: OutlineInputBorder(
                          borderRadius: BorderRadius.circular(30),
                          borderSide: BorderSide.none,
                        ),
                      ),
                    ),

                    const SizedBox(height: 15),

                    const Row(
                      children: [
                        Icon(
                          Icons.location_on_outlined,
                          color: Colors.white,
                        ),
                        SizedBox(width: 8),
                        Text(
                          'Lazimpat, Kathmandu',
                          style: TextStyle(
                            color: Colors.white,
                            fontSize: 14,
                          ),
                        ),
                        Icon(
                          Icons.keyboard_arrow_down,
                          color: Colors.white,
                        ),
                      ],
                    ),
                  ],
                ),
              ),
            ),

            // Explore Our Services
            const Padding(
              padding: EdgeInsets.all(20),
              child: Align(
                alignment: Alignment.centerLeft,
                child: Text(
                  'Explore Our Services',
                  style: TextStyle(
                    fontSize: 20,
                    fontWeight: FontWeight.bold,
                    color: Colors.black,
                  ),
                ),
              ),
            ),

            // Service Categories
            SizedBox(
              height: 300,
              child: GridView.count(
                padding: const EdgeInsets.all(12),
                crossAxisCount: 2,
                crossAxisSpacing: 12,
                mainAxisSpacing: 12,
                children: [
                  Card(
                    child: Column(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: const [
                        Icon(
                          Icons.plumbing,
                          size: 40,
                          color: Color(0xFF2455D6),
                        ),
                        SizedBox(height: 10),
                        Text('Plumbing'),
                      ],
                    ),
                  ),

                  Card(
                    child: Column(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: const [
                        Icon(
                          Icons.electrical_services,
                          size: 40,
                          color: Color(0xFF2455D6),
                        ),
                        SizedBox(height: 10),
                        Text('Electrical'),
                      ],
                    ),
                  ),

                  Card(
                    child: Column(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: const [
                        Icon(
                          Icons.handyman,
                          size: 40,
                          color: Color(0xFF2455D6),
                        ),
                        SizedBox(height: 10),
                        Text('Carpentry'),
                      ],
                    ),
                  ),

                  Card(
                    child: Column(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: const [
                        Icon(
                          Icons.format_paint,
                          size: 40,
                          color: Color(0xFF2455D6),
                        ),
                        SizedBox(height: 10),
                        Text('Painting'),
                      ],
                    ),
                  ),
                ],
              ),
            ),

            // Active Booking Heading
            const Padding(
              padding: EdgeInsets.all(20),
              child: Align(
                alignment: Alignment.centerLeft,
                child: Text(
                  'Active Booking',
                  style: TextStyle(
                    fontSize: 20,
                    fontWeight: FontWeight.bold,
                  ),
                ),
              ),
            ),

            // Active Booking Card
            Card(
              child: Padding(
                padding: const EdgeInsets.all(15),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: const [
                    Text(
                      'Plumbing Service',
                      style: TextStyle(
                        fontSize: 18,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                    SizedBox(height: 10),
                    Text('Provider: Rajesh Sharma'),
                    SizedBox(height: 8),
                    Text('Date: 28 December 2026'),
                    SizedBox(height: 8),
                    Text('Time: 10:00 AM'),
                    SizedBox(height: 10),
                    Text(
                      'Confirmed',
                      style: TextStyle(
                        color: Colors.green,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                  ],
                ),
              ),
            ),

            const SizedBox(height: 20),

            const SizedBox(height: 20),

// AI Service Heading
const Padding(
  padding: EdgeInsets.all(20),
  child: Align(
    alignment: Alignment.centerLeft,
    child: Text(
      'AI Service Assistant',
      style: TextStyle(
        fontSize: 20,
        fontWeight: FontWeight.bold,
      ),
    ),
  ),
),

// AI Service Card
Card(
  child: Padding(
    padding: const EdgeInsets.all(20),
    child: Column(
      children: const [
        Icon(
          Icons.camera_alt,
          size: 45,
          color: Color(0xFF2455D6),
        ),
        SizedBox(height: 10),
        Text(
          'Identify Your Home Problem',
          style: TextStyle(
            fontSize: 16,
            fontWeight: FontWeight.bold,
          ),
        ),
        SizedBox(height: 8),
        Text(
          'Upload a photo and get service suggestions.',
          textAlign: TextAlign.center,
        ),
      ],
    ),
  ),
),

// Top Professionals Heading
const Padding(
  padding: EdgeInsets.all(20),
  child: Align(
    alignment: Alignment.centerLeft,
    child: Text(
      'Top Professionals',
      style: TextStyle(
        fontSize: 20,
        fontWeight: FontWeight.bold,
      ),
    ),
  ),
),

// First Professional
Card(
  child: Padding(
    padding: const EdgeInsets.all(15),
    child: Row(
      children: [
        const CircleAvatar(
          radius: 30,
          backgroundColor: Color(0xFF2455D6),
          child: Icon(
            Icons.person,
            color: Colors.white,
          ),
        ),
        const SizedBox(width: 15),
        const Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              'Rajesh Sharma',
              style: TextStyle(
                fontSize: 16,
                fontWeight: FontWeight.bold,
              ),
            ),
            SizedBox(height: 5),
            Text('Plumber'),
            SizedBox(height: 5),
            Row(
              children: [
                Icon(Icons.star, color: Colors.orange, size: 18),
                Text('4.8'),
              ],
            ),
          ],
        ),
      ],
    ),
  ),
),

// Second Professional
Card(
  child: Padding(
    padding: const EdgeInsets.all(15),
    child: Row(
      children: [
        const CircleAvatar(
          radius: 30,
          backgroundColor: Color(0xFF2455D6),
          child: Icon(
            Icons.person,
            color: Colors.white,
          ),
        ),
        const SizedBox(width: 15),
        const Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              'Suresh Thapa',
              style: TextStyle(
                fontSize: 16,
                fontWeight: FontWeight.bold,
              ),
            ),
            SizedBox(height: 5),
            Text('Electrician'),
            SizedBox(height: 5),
            Row(
              children: [
                Icon(Icons.star, color: Colors.orange, size: 18),
                Text('4.7'),
              ],
            ),
          ],
        ),
      ],
    ),
  ),
),

// Third Professional
Card(
  child: Padding(
    padding: const EdgeInsets.all(15),
    child: Row(
      children: [
        const CircleAvatar(
          radius: 30,
          backgroundColor: Color(0xFF2455D6),
          child: Icon(
            Icons.person,
            color: Colors.white,
          ),
        ),
        const SizedBox(width: 15),
        const Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              'Amit Gurung',
              style: TextStyle(
                fontSize: 16,
                fontWeight: FontWeight.bold,
              ),
            ),
            SizedBox(height: 5),
            Text('Carpenter'),
            SizedBox(height: 5),
            Row(
              children: [
                Icon(Icons.star, color: Colors.orange, size: 18),
                Text('4.9'),
              ],
            ),
          ],
        ),
      ],
    ),
  ),
),

const SizedBox(height: 20),

          ],
        ),
      ),
      backgroundColor: Colors.white,
    );
  }
}
