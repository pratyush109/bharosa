import 'package:material_ui/material_ui.dart';

import 'onboarding_page.dart';

class SplashScreen extends StatelessWidget {
  const SplashScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final screenHeight = MediaQuery.of(context).size.height;
    final screenWidth = MediaQuery.of(context).size.width;

    return Scaffold(
      backgroundColor: Colors.white,

      body: SafeArea(
        child: Center(
          child: Padding(
            padding: const EdgeInsets.symmetric(horizontal: 24),

            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Container(
                  width: screenWidth * 0.24,
                  height: screenWidth * 0.24,

                  decoration: BoxDecoration(
                    color: const Color(0xFF2455D6),
                    borderRadius: BorderRadius.circular(100),
                  ),

                  child: Center(
                    child: Image.asset(
                      'assets/images/bharosa_icon.png',
                      width: screenWidth * 0.15,
                      height: screenWidth * 0.15,
                      fit: BoxFit.contain,
                    ),
                  ),
                ),

                SizedBox(height: screenHeight * 0.025),

                const Text(
                  'Bharosa',
                  style: TextStyle(
                    fontSize: 36,
                    fontWeight: FontWeight.w600,
                    color: Color(0xFF2455D6),
                  ),
                ),

                const SizedBox(height: 8),

                const Text(
                  'Trusted Home Services',
                  style: TextStyle(
                    fontSize: 16,
                    fontWeight: FontWeight.w400,
                    color: Colors.black54,
                    letterSpacing: 0.5,
                  ),
                ),

                SizedBox(height: screenHeight * 0.045),

                SizedBox(
                  width: double.infinity,
                  height: 54,

                  child: ElevatedButton(
                    style: ElevatedButton.styleFrom(
                      backgroundColor: const Color(0xFF2455D6),
                      foregroundColor: Colors.white,

                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(14),
                      ),
                    ),

                    onPressed: () {
                      Navigator.push(
                        context,
                        MaterialPageRoute(
                          builder: (context) => const OnboardingPage(),
                        ),
                      );
                    },

                    child: const Text(
                      'Continue',
                      style: TextStyle(
                        fontSize: 16,
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
