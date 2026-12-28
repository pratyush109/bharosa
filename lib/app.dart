import 'package:bharosa/pages/Customer_Page/splash_page.dart';
import 'package:material_ui/material_ui.dart';

class Myapp extends StatelessWidget {
  const Myapp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      home: SplashScreen(),
      theme:  ThemeData(fontFamily: 'Poppins'),
      
      );
  }
}
//