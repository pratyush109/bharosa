import 'package:material_ui/material_ui.dart';

import 'provider_personal_info_page.dart';
import '../Customer_Page/customer_login_page.dart';
import '../Provider_Page/provider_dashboard_page.dart';

class ProviderLoginPage extends StatefulWidget {
  const ProviderLoginPage({super.key});

  @override
  State<ProviderLoginPage> createState() => _ProviderLoginScreenState();
}

class _ProviderLoginScreenState extends State<ProviderLoginPage> {
 final TextEditingController emailController = TextEditingController();
final TextEditingController passwordController = TextEditingController();

  final GlobalKey<FormState> _formKey = GlobalKey<FormState>();

  final Color bharosaBlue = const Color(0xFF2455D6);

  final _gap = const SizedBox(height: 10);

  void login() {
    if (!_formKey.currentState!.validate()) return;

    Navigator.push(
      context,
      MaterialPageRoute(builder: (context) => const ProviderDashboardPage()),
    );
  }

  @override
  void dispose() {
  emailController.dispose();
passwordController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,

      body: SafeArea(
        child: SingleChildScrollView(
          child: Form(
            key: _formKey,

            child: Padding(
              padding: const EdgeInsets.symmetric(horizontal: 25),

              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const SizedBox(height: 45),

                  Row(
                    children: [
                      Image.asset(
                        'assets/images/bharosa_icon.png',
                        width: 45,
                        height: 45,
                      ),

                      const SizedBox(width: 10),

                      const Text(
                        'Bharosa',
                        style: TextStyle(
                          fontSize: 22,
                          fontWeight: FontWeight.bold,
                          color: Color(0xFF2455D6),
                        ),
                      ),
                    ],
                  ),

                  const SizedBox(height: 35),

                  const Text(
                    'Continue to your provider account',
                    style: TextStyle(fontSize: 22, fontWeight: FontWeight.bold),
                  ),

                  const SizedBox(height: 10),

                  Container(
                    height: 50,
                    padding: const EdgeInsets.all(5),
                    decoration: BoxDecoration(
                      color: const Color(0xFFEEF3F8),
                      borderRadius: BorderRadius.circular(12),
                    ),
                    child: Row(
                      children: [
                        roleButton(context, 'Customer', bharosaBlue),
                        roleButton(context, 'Provider', bharosaBlue),
                      ],
                    ),
                  ),

                  const SizedBox(height: 35),

                  const Text(
                    'Email Address',
                    style: TextStyle(fontWeight: FontWeight.bold),
                  ),

                  _gap,

                  ProviderTextFormFieldWidget(
                    controller: emailController,
                    hintText: 'Enter your email address ',
                    errorText: 'Please enter your  email address',
                    keyboardType: TextInputType.emailAddress,
                    prefixIcon : Icons.email_outlined,
                  ),

                  const SizedBox(height: 20),

                    const Text(
                    'Password',
                    style: TextStyle(fontWeight: FontWeight.bold),
                  ),

                  _gap,

                  ProviderTextFormFieldWidget(
                    controller: passwordController,
                    hintText: 'Enter your password',
                    errorText: 'Please enter your  password',
                    
                    prefixIcon : Icons.lock_outlined,
                    isPassword: true,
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
                 
                  const SizedBox(height: 20),

                  

                  SizedBox(
                    height: 50,

                    child: ProviderButtonWidget(text: 'Login', onPressed: login),
                  ),

                  const SizedBox(height: 20),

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

                  const SizedBox(height: 20),
                 SizedBox(
                    width: double.infinity,
                    height: 48,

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

                  const SizedBox(height: 30),

                  Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      const Text(
                        "Don't have a provider account?",
                        style: TextStyle(color: Colors.grey),
                      ),

                      TextButton(
                        onPressed: () {
                          Navigator.push(
                            context,
                            MaterialPageRoute(
                              builder: (context) =>
                                  const ProviderPersonalInfoPage(),
                            ),
                          );
                        },

                        child: Text(
                          'Create Account',
                          style: TextStyle(
                            color: bharosaBlue,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                      ),
                    ],
                  ),

                  const SizedBox(height: 25),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}
//
Widget roleButton(BuildContext context, String role, Color bharosaBlue) {
  bool isSelected = role == 'Provider';

  return Expanded(
    child: ElevatedButton(
      onPressed: () {
        if (role == 'Customer') {
          Navigator.push(
            context,
            MaterialPageRoute(builder: (context) => const CustomerLoginPage()),
          );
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
    ),
  );
}

class ProviderButtonWidget extends StatelessWidget {
  const ProviderButtonWidget({
    super.key,
    required this.text,
    required this.onPressed,
  });

  final String text;
  final VoidCallback? onPressed;

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      width: double.infinity,

      child: ElevatedButton(
        style: ElevatedButton.styleFrom(
          backgroundColor: const Color(0xFF2455D6),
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

class ProviderTextFormFieldWidget extends StatelessWidget {
  const ProviderTextFormFieldWidget({
    super.key,
    required this.controller,
    required this.hintText,
    required this.errorText,
    this.keyboardType = TextInputType.text,
    this.prefixIcon,
    this.isPassword = false,
  });

  final TextEditingController controller;
  final String hintText;
  final String errorText;
  final TextInputType keyboardType;
  final IconData? prefixIcon;
  final bool isPassword;

  @override
  Widget build(BuildContext context) {
    return TextFormField(
      controller: controller,
      keyboardType: keyboardType,
      obscureText: isPassword,

      decoration: InputDecoration(
        hintText: hintText,

         prefixIcon: Icon(prefixIcon),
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


        return null;
      },
    );
  }
}
