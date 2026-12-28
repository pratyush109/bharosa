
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
                        Expanded(child: roleButton('Customer')),
                        Expanded(child: roleButton('Provider')),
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
    this.isPasswordVisible = false,
    this.onVisibilityChanged,
  });

  final TextEditingController controller;
  final String hintText;
  final String errorText;
  final TextInputType keyboardType;
  final IconData prefixIcon;

  final bool isEmail;
  final bool isPassword;
  final bool isPasswordVisible;
  final VoidCallback? onVisibilityChanged;

  @override
  Widget build(BuildContext context) {
    return TextFormField(
      controller: controller,
      keyboardType: keyboardType,

      obscureText: isPassword && !isPasswordVisible,

      decoration: InputDecoration(
        hintText: hintText,

        hintStyle: const TextStyle(
          color: Colors.grey,
          fontSize: 13,
        ),

        prefixIcon: Icon(
          prefixIcon,
          color: Colors.blueGrey,
          size: 21,
        ),

        suffixIcon: isPassword
            ? IconButton(
                onPressed: onVisibilityChanged,
                icon: Icon(
                  isPasswordVisible
                      ? Icons.visibility_off_outlined
                      : Icons.visibility_outlined,
                  color: Colors.blueGrey,
                ),
              )
            : null,

        filled: true,
        fillColor: const Color(0xFFF8FAFC),

        contentPadding: const EdgeInsets.symmetric(
          horizontal: 15,
          vertical: 17,
        ),

        border: OutlineInputBorder(
          borderRadius: BorderRadius.circular(13),
          borderSide: BorderSide.none,
        ),

        enabledBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(13),
          borderSide: const BorderSide(
            color: Color(0xFFE0E5EC),
          ),
        ),

        focusedBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(13),
          borderSide: const BorderSide(
            color: Color(0xFF2455D6),
            width: 1.5,
          ),
        ),
      ),

      validator: (value) {
        if (value == null || value.trim().isEmpty) {
          return errorText;
        }

        if (isEmail &&
            !RegExp(r'^[^@]+@[^@]+\.[^@]+$')
                .hasMatch(value.trim())) {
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
      height: 52,

      child: ElevatedButton(
        style: ElevatedButton.styleFrom(
          backgroundColor: buttonColor,
          foregroundColor: Colors.white,
          elevation: 2,

          textStyle: const TextStyle(
            fontSize: 16,
            fontWeight: FontWeight.w600,
          ),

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
