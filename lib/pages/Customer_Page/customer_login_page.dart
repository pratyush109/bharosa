
import 'package:material_ui/material_ui.dart';

import 'customer_signup_page.dart';
import '../Provider_Page/provider_login_page.dart';
import 'customer_dashboard_page.dart';
import '../../../widgets/customer_text_form_field_widget.dart';
import '../../../widgets/customer_button_widget.dart';
import '../../../widgets/customer_role_button_widget.dart';

class CustomerLoginPage extends StatefulWidget {
  const CustomerLoginPage({super.key});

  @override
  State<CustomerLoginPage> createState() => _CustomerLoginPageState();
}

class _CustomerLoginPageState extends State<CustomerLoginPage> {
  final TextEditingController emailController = TextEditingController();
  final TextEditingController passwordController = TextEditingController();

  final _formKey = GlobalKey<FormState>();

  String selectedRole = 'Customer';

  final Color bharosaBlue = const Color(0xFF2455D6);

  bool isPasswordVisible = false;

  @override
  void dispose() {
    emailController.dispose();
    passwordController.dispose();
    super.dispose();
  }

  void login() {
    if (!_formKey.currentState!.validate()) return;

    Navigator.push(
      context,
      MaterialPageRoute(
        builder: (context) => const CustomerDashboardPage(),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {

    final screenHeight = MediaQuery.of(context).size.height;

    return Scaffold(
      backgroundColor: Colors.white,

      body: SafeArea(
        child: SingleChildScrollView(
          child: Padding(
            padding: const EdgeInsets.symmetric(horizontal: 25),

            child: Form(
              key: _formKey,

              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,

                children: [

                  SizedBox(height: screenHeight * 0.055),

          
                  Row(
                    children: [
                      Container(
                        width: 45,
                        height: 45,

                        decoration: BoxDecoration(
                          color: const Color(0xFF2455D6),
                          borderRadius: BorderRadius.circular(13),
                        ),

                        child: Center(
                          child: Image.asset(
                            'assets/images/bharosa_icon.png',
                            width: 32,
                            height: 32,
                          ),
                        ),
                      ),

                      const SizedBox(width: 12),

                      const Text(
                        'Bharosa',
                        style: TextStyle(
                          fontSize: 22,
                          fontWeight: FontWeight.w600,
                          color: Color(0xFF2455D6),
                        ),
                      ),
                    ],
                  ),

                  SizedBox(height: screenHeight * 0.045),

              
                  const Text(
                    'Welcome Back!',
                    style: TextStyle(
                      fontSize: 28,
                      fontWeight: FontWeight.w600,
                      color: Colors.black,
                    ),
                  ),

                  const SizedBox(height: 8),

                  const Text(
                    'Continue to your account',
                    style: TextStyle(
                      fontSize: 15,
                      color: Colors.black54,
                    ),
                  ),

                  const SizedBox(height: 25),

               
                  Container(
                    height: 54,
                    padding: const EdgeInsets.all(5),

                    decoration: BoxDecoration(
                      color: const Color(0xFFEEF3F8),
                      borderRadius: BorderRadius.circular(14),
                    ),

                    child: Row(
  children: [
    CustomerRoleButtonWidget(
      role: 'Customer',
      isSelected: selectedRole == 'Customer',
      buttonColor: bharosaBlue,
      onPressed: () {
        setState(() {
          selectedRole = 'Customer';
        });
      },
    ),

    CustomerRoleButtonWidget(
      role: 'Provider',
      isSelected: selectedRole == 'Provider',
      buttonColor: bharosaBlue,
      onPressed: () {
        Navigator.push(
          context,
          MaterialPageRoute(
            builder: (context) => const ProviderLoginPage(),
          ),
        );
      },
    ),
  ],
),
                  ),

                  const SizedBox(height: 28),

             
                  const Text(
                    'Email Address',
                    style: TextStyle(
                      fontSize: 14,
                      fontWeight: FontWeight.w600,
                    ),
                  ),

                  const SizedBox(height: 10),

                  CustomerTextFormFieldWidget(
                    controller: emailController,
                    hintText: 'Enter your email address',
                    errorText: 'Please enter a valid email',
                    keyboardType: TextInputType.emailAddress,
                    prefixIcon: Icons.email_outlined,
                    isEmail: true,
                  ),

                  const SizedBox(height: 22),

                  const Text(
                    'Password',
                    style: TextStyle(
                      fontSize: 14,
                      fontWeight: FontWeight.w600,
                    ),
                  ),

                  const SizedBox(height: 10),

                  CustomerTextFormFieldWidget(
                    controller: passwordController,
                    hintText: 'Enter your password',
                    errorText: 'Please enter your password',
                    keyboardType: TextInputType.visiblePassword,
                    prefixIcon: Icons.lock_outline,
                    isPassword: true,
                    isPasswordVisible: isPasswordVisible,
                    onVisibilityChanged: () {
                      setState(() {
                        isPasswordVisible = !isPasswordVisible;
                      });
                    },
                  ),

                 
                  Align(
                    alignment: Alignment.centerRight,

                    child: TextButton(
                      onPressed: () {},

                      child: Text(
                        'Forgot Password?',
                        style: TextStyle(
                          color: bharosaBlue,
                          fontWeight: FontWeight.w600,
                        ),
                      ),
                    ),
                  ),

                  const SizedBox(height: 12),

                  CustomerButtonWidget(
                    text: 'Login',
                    onPressed: login,
                    buttonColor: bharosaBlue,
                  ),

                  const SizedBox(height: 25),
                  const Row(
                    children: [
                      Expanded(child: Divider()),

                      Padding(
                        padding: EdgeInsets.symmetric(horizontal: 15),
                        child: Text(
                          'OR',
                          style: TextStyle(
                            color: Colors.grey,
                            fontSize: 13,
                          ),
                        ),
                      ),

                      Expanded(child: Divider()),
                    ],
                  ),

                  const SizedBox(height: 22),

           
                  SizedBox(
                    width: double.infinity,
                    height: 52,

                    child: OutlinedButton.icon(
                      onPressed: () {},

                      icon: Icon(
                        Icons.fingerprint,
                        color: bharosaBlue,
                        size: 23,
                      ),

                      label: Text(
                        'Login with Fingerprint',
                        style: TextStyle(
                          color: bharosaBlue,
                          fontWeight: FontWeight.w600,
                          fontSize: 14,
                        ),
                      ),

                      style: OutlinedButton.styleFrom(
                        side: BorderSide(
                          color: bharosaBlue.withValues(alpha: 0.5),
                        ),

                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(13),
                        ),
                      ),
                    ),
                  ),

                  const SizedBox(height: 25),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.center,

                    children: [
                      const Text(
                        'New to Bharosa?',
                        style: TextStyle(
                          color: Colors.black54,
                          fontSize: 13,
                        ),
                      ),

                      TextButton(
                        onPressed: () {
                          Navigator.push(
                            context,
                            MaterialPageRoute(
                              builder: (context) =>
                                  const CustomerSignupPage(),
                            ),
                          );
                        },

                        child: Text(
                          'Create an account',
                          style: TextStyle(
                            color: bharosaBlue,
                            fontWeight: FontWeight.w600,
                            fontSize: 13,
                          ),
                        ),
                      ),
                    ],
                  ),

                  const SizedBox(height: 20),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }


  Widget roleButton(String role) {
    bool isSelected = selectedRole == role;

    return ElevatedButton(
      onPressed: () {
        if (role == 'Provider') {
          Navigator.push(
            context,
            MaterialPageRoute(
              builder: (context) => const ProviderLoginPage(),
            ),
          );
        } else {
          setState(() {
            selectedRole = 'Customer';
          });
        }
      },

      style: ElevatedButton.styleFrom(
        backgroundColor: isSelected
            ? Colors.white
            : Colors.transparent,

        foregroundColor: isSelected
            ? bharosaBlue
            : Colors.blueGrey,

        elevation: isSelected ? 2 : 0,
        shadowColor: Colors.transparent,

        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(11),
        ),
      ),

      child: Text(
        role,
        style: const TextStyle(
          fontWeight: FontWeight.w600,
          fontSize: 14,
        ),
      ),
    );
  }
}


