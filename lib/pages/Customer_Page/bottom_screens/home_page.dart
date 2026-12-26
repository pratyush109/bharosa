
import 'package:material_ui/material_ui.dart';

class HomePage extends StatelessWidget {
  const HomePage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Container(
        width: double.infinity,
        height: 200,
        color: const Color(0xFF2455D6),

        child: Padding(padding: const EdgeInsets.all(20),
        
        child: Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            const Icon(
              Icons.menu,
              color: Colors.white,
            ),
            const Icon(
              Icons.notifications_outlined,
              color: Colors.white,
            )
          ],
        ),
        ),
      ),
    );
  }
}