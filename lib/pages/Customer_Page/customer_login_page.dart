import 'package:material_ui/material_ui.dart';

import 'customer_signup_page.dart';
import '../Provider_Page/provider_login_page.dart';
import 'customer_dashboard_page.dart';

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

  final _gap = const SizedBox(height: 20);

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
      MaterialPageRoute(builder: (context) => const CustomerDashboardPage()),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,

      body: SafeArea(
        child: SingleChildScrollView(
          child: Padding(
            padding: const EdgeInsets.symmetric(horizontal: 30),

            child: Form(
              key: _formKey,

              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,

                children: [
                  const SizedBox(height: 60),

                  Row(
                    children: [
                      Image.asset(
                        'assets/images/bharosa_icon.png',
                        width: 40,
                        height: 40,
                      ),

                      const SizedBox(width: 10),

                      const Text(
                        'Bharosa',
                        style: TextStyle(
                          fontSize: 18,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                    ],
                  ),

                  const SizedBox(height: 25),

                  const Text(
                    'Continue to your account',
                    style: TextStyle(fontSize: 22, fontWeight: FontWeight.bold),
                  ),

                  _gap,

                  Container(
                    height: 50,
                    padding: const EdgeInsets.all(5),

                    decoration: BoxDecoration(
                      color: const Color(0xFFEEF3F8),
                      borderRadius: BorderRadius.circular(12),
                    ),

                    child: Row(
                      children: [
                        Expanded(child: roleButton('Customer')),

                        Expanded(child: roleButton('Provider')),
                      ],
                    ),
                  ),

                  _gap,

                  const Text(
                    'Email Address',
                    style: TextStyle(fontWeight: FontWeight.bold),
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
                    style: TextStyle(fontWeight: FontWeight.bold),
                  ),

                  const SizedBox(height: 10),

                  CustomerTextFormFieldWidget(
                    controller: passwordController,
                    hintText: 'Enter your password',
                    errorText: 'Please enter your password',
                    keyboardType: TextInputType.visiblePassword,
                    prefixIcon: Icons.lock_outline,
                  
                  ),
 
 Align(alignment: Alignment.centerRight,
 child: TextButton(
  onPressed:(){

  },
  child: const Text('Forgot Password?', style: TextStyle(color: Color(0xFF2455D6),
  fontWeight: FontWeight.bold,
  ),)
 )
 ),
                  const SizedBox(height: 22),

                  CustomerButtonWidget(
                    text: 'Login',
                    onPressed: login,
                    buttonColor: bharosaBlue,
                  ),

                  _gap,

                  const Row(
                    children: [
                      Expanded(child: Divider()),

                      Padding(
                        padding: EdgeInsets.symmetric(horizontal: 12),
                        child: Text('OR', style: TextStyle(color: Colors.grey)),
                      ),

                      Expanded(child: Divider()),
                    ],
                  ),

                  _gap,

                  SizedBox(
                    width: double.infinity,
                    height: 48,
                    //
                    child: OutlinedButton.icon(
                      onPressed: () {},

                      icon: const Icon(
                        Icons.fingerprint,
                        color: Color(0xFF2455D6),
                      ),

                      label: const Text(
                        'Login with Fingerprint',
                        style: TextStyle(
                          color: Color(0xFF2455D6),
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                    ),
                  ),

                  const SizedBox(height: 40),

                  Row(
                    mainAxisAlignment: MainAxisAlignment.center,

                    children: [
                      const Text(
                        'New to Bharosa? ',
                        style: TextStyle(color: Colors.grey),
                      ),

                      TextButton(
                        onPressed: () {
                          Navigator.push(
                            context,
                            MaterialPageRoute(
                              builder: (context) => const CustomerSignupPage(),
                            ),
                          );
                        },

                        child: Text(
                          'Create an account',
                          style: TextStyle(
                            color: bharosaBlue,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                      ),
                    ],
                  ),

                  const SizedBox(height: 30),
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
            MaterialPageRoute(builder: (context) => const ProviderLoginPage()),
          );
        } else {
          setState(() {
            selectedRole = 'Customer';
          });
        }
      },

      style: ElevatedButton.styleFrom(
        backgroundColor: isSelected ? Colors.white : Colors.transparent,

        foregroundColor: isSelected ? bharosaBlue : Colors.blueGrey,

        elevation: 0,

        shadowColor: Colors.transparent,

        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(10)),
      ),

      child: Text(role, style: const TextStyle(fontWeight: FontWeight.bold)),
    );
  }
}

class CustomerTextFormFieldWidget extends StatelessWidget {
  const CustomerTextFormFieldWidget({
    super.key,
    required this.controller,
    required this.hintText,
    required this.errorText,
    required this.keyboardType,
    required this.prefixIcon,
    this.isEmail = false,
    this.isPassword = false,

  });

  final TextEditingController controller;
  final String hintText;
  final String errorText;
  final TextInputType keyboardType;
    final IconData prefixIcon;
  final bool isEmail;
  final bool isPassword;

  @override
  Widget build(BuildContext context) {
    return TextFormField(
      controller: controller,
      keyboardType: keyboardType,

      decoration: InputDecoration(
        hintText: hintText,

      prefixIcon: Icon(prefixIcon),
      
        border: OutlineInputBorder(
          borderRadius: BorderRadius.circular(13),
        ),

        enabledBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(13),
          borderSide: const BorderSide(color: Colors.grey),
        ),

        focusedBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(13),
          borderSide: const BorderSide(color: Color(0xFF2455D6)),
        ),
      ),

      validator: (value) {
        if (value == null || value.trim().isEmpty) {
          return errorText;
        }

        if (isEmail && 
        !RegExp(r'^[^@]+@[^@]+\.[^@]+$').hasMatch(value.trim())) {
          return errorText;
        }

        return null;
      },
    );
  }
}

class CustomerButtonWidget extends StatelessWidget {
  const CustomerButtonWidget({
    super.key,
    required this.text,
    required this.onPressed,
    required this.buttonColor,
  });

  final String text;
  final VoidCallback? onPressed;
  final Color buttonColor;

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      width: double.infinity,
      height: 48,

      child: ElevatedButton(
        style: ElevatedButton.styleFrom(
          backgroundColor: buttonColor,
          foregroundColor: Colors.white,
          elevation: 5,

          textStyle: const TextStyle(fontSize: 16, fontWeight: FontWeight.bold),

          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(13),
          ),
        ),

        onPressed: onPressed,

        child: Text(text),
      ),
    );
  }
}
