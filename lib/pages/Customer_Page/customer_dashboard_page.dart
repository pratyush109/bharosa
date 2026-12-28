import 'package:bharosa/pages/Customer_Page/bottom_screens/booking_page.dart';
import 'package:bharosa/pages/Customer_Page/bottom_screens/home_page.dart';
import 'package:bharosa/pages/Customer_Page/bottom_screens/profile_page.dart';
import 'package:bharosa/pages/Customer_Page/bottom_screens/service_page.dart';
import 'package:material_ui/material_ui.dart';

class CustomerDashboardPage extends StatefulWidget {
  const CustomerDashboardPage({super.key});

  @override
  State<CustomerDashboardPage> createState() => _CustomerDashboardPageState();
}

class _CustomerDashboardPageState extends State<CustomerDashboardPage> {
  int _selectedIndex = 0;
//
  List<Widget> lstBottomScreen = [
    const HomePage(),
    const ServicePage(),
    const BookingPage(),
    const ProfilePage(),
  ];
  @override
  Widget build(BuildContext context) {
    return Scaffold(

      body: lstBottomScreen[_selectedIndex],
      bottomNavigationBar: BottomNavigationBar(
        type: BottomNavigationBarType.fixed,

        backgroundColor: Colors.white,
        selectedItemColor: const Color(0xFF2455D6),
        unselectedItemColor: Colors.grey,
        currentIndex: _selectedIndex,
        items: const [
          BottomNavigationBarItem(icon: Icon(Icons.home), label: 'Home'),
          BottomNavigationBarItem(icon: Icon(Icons.search), label: 'Service'),
          BottomNavigationBarItem(
            icon: Icon(Icons.calendar_month),
            label: 'Booking',
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.account_circle_rounded),
            label: 'Profile',


            
          ),
          
        ],

        onTap: (index) {
          setState(() {
            _selectedIndex = index;
          });
        },
      ),

      backgroundColor: Colors.white,

     
    );
  }
}
