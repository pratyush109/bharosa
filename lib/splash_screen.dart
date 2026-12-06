import 'package:flutter/material.dart';

class SplashScreen extends StatelessWidget {
  const SplashScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color.fromARGB(255, 255, 255, 255),

      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Container(
              width: 50,
              height: 50,
             decoration: BoxDecoration(
             color: Colors.blue,
             borderRadius: BorderRadius.circular(100),
    ),
              child: Center(
                child: Image.asset(
                  'assets/images/bharosa_icon.png',
                  width: 180,
                  height: 180,
                ),
              ),
            ),
            SizedBox(height: 20),

            Text(
              'Bharosa',
              style: TextStyle(
                fontSize: 36,
                fontWeight: FontWeight.bold,
                color: Colors.black,
              ),
            ),
            SizedBox(height: 10),

            Text(
              'Trusted Home Services',
              style: TextStyle(fontSize: 16, color: Colors.black),
            ),
          ],
        ),
      ),
    );
  }
}
