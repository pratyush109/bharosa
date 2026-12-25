import 'package:material_ui/material_ui.dart';

import 'provider_professional_info_page.dart';

class ProviderPersonalInfoPage extends StatefulWidget {
  const ProviderPersonalInfoPage({super.key});

  @override
  State<ProviderPersonalInfoPage> createState() =>
      _ProviderPersonalInfoScreenState();
}

class _ProviderPersonalInfoScreenState extends State<ProviderPersonalInfoPage> {
  final TextEditingController nameController = TextEditingController();
  final TextEditingController emailController = TextEditingController();
  final TextEditingController mobileController = TextEditingController();
  final TextEditingController passwordController = TextEditingController();
  final TextEditingController confirmPasswordController = TextEditingController();
  final Color bharosaBlue = const Color(0xFF2455D6);

  final _formKey = GlobalKey<FormState>();

  final _gap = const SizedBox(height: 10);

  void continueToNextPage() {
    if (!_formKey.currentState!.validate()) return;

    Navigator.push(
      context,
      MaterialPageRoute(
        builder: (context) => ProviderProfessionalInfoPage(
          fullName: nameController.text,
          email: emailController.text,
          mobile: mobileController.text,
        ),
      ),
    );
  }

  @override
  void dispose() {
    nameController.dispose();
    emailController.dispose();
    mobileController.dispose();
    passwordController.dispose();
    confirmPasswordController.dispose();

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
                        width: 40,
                        height: 40,
                      ),

                      const SizedBox(width: 10),

                      const Text(
                        'Bharosa',
                        style: TextStyle(
                          fontSize: 18,
                          fontWeight: FontWeight.bold,
                          color: Color(0xFF2455D6),
                        ),
                      ),
                    ],
                  ),

                  const SizedBox(height: 28),

                  const Text(
                    'Personal Information',
                    style: TextStyle(fontSize: 22, fontWeight: FontWeight.bold),
                  ),

                  const SizedBox(height: 25),

                  const Text(
                    'Full name',
                    style: TextStyle(fontWeight: FontWeight.bold),
                  ),

                  _gap,

                  ProviderTextFormFieldWidget(
                    controller: nameController,
                    hintText: 'Enter your full name',
                    errorText: 'Please enter your full name',
                    prefixIcon: Icons.person_outline,
                  ),

                  const SizedBox(height: 22),

                  const Text(
                    'Email address',
                    style: TextStyle(fontWeight: FontWeight.bold),
                  ),

                  _gap,

                  ProviderTextFormFieldWidget(
                    controller: emailController,
                    hintText: 'Enter your email address',
                    errorText: 'Please enter your email address',
                    keyboardType: TextInputType.emailAddress,
                    prefixIcon: Icons.email_outlined,
                    isEmail: true,
                  ),

                  const SizedBox(height: 22),

                  const Text(
                    'Mobile number',
                    style: TextStyle(fontWeight: FontWeight.bold),
                  ),

                  _gap,

                  ProviderTextFormFieldWidget(
                    controller: mobileController,
                    hintText: 'Enter your mobile number',
                    errorText: 'Please enter your mobile number',
                    keyboardType: TextInputType.phone,
                    prefixIcon: Icons.phone_android,
                    isMobile: true,
                  ),

_gap,
                  

const Text(
  'Password',
  style: TextStyle(fontWeight: FontWeight.bold),
),

ProviderTextFormFieldWidget(
  controller: passwordController,
  hintText: 'Enter your password',
  errorText: 'Please enter your password',
  prefixIcon: Icons.lock_outline,
    isPassword: true,
),

_gap,

const Text(
  'Confirm Password',
  style: TextStyle(fontWeight: FontWeight.bold),
),

_gap,

ProviderTextFormFieldWidget(
  controller: confirmPasswordController,
  hintText: 'Confirm your password',
  errorText: 'Please confirm your password',
  prefixIcon: Icons.lock_outline,
  isConfirmPassword: true,
  passwordController: passwordController,
    isPassword: true,
),
  const SizedBox(height: 25),
                  SizedBox(
                    width: double.infinity,
                    height: 48,

                    child: OutlinedButton.icon(
                      onPressed: () {},

                      icon: Icon(Icons.camera_alt_outlined, color: bharosaBlue),

                      label: Text(
                        'Add profile picture',
                        style: TextStyle(color: bharosaBlue),
                      ),
                    ),
                  ),

                  const SizedBox(height: 35),

                  SizedBox(
                    height: 48,

                    child: ProviderButtonWidget(
                      text: 'Continue ',
                      onPressed: continueToNextPage,
                    ),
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
}

class ProviderButtonWidget extends StatelessWidget {
  const ProviderButtonWidget({
    super.key,
    required this.text,
    required this.onPressed,
  });

  final String text;
  final VoidCallback? onPressed;
//
  @override
  Widget build(BuildContext context) {
    return SizedBox(
      width: double.infinity,

      child: ElevatedButton(
        style: ElevatedButton.styleFrom(
          backgroundColor: const Color(0xFF2455D6),
          foregroundColor: Colors.white,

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
    required this.prefixIcon,
    this.keyboardType = TextInputType.text,
    this.isMobile = false,
    this.isEmail = false,
    this.isConfirmPassword = false,
    this.passwordController,
    this.isPassword = false,
    
  });

  final TextEditingController controller;
  final String hintText;
  final String errorText;
  final IconData prefixIcon;
  final TextInputType keyboardType;
  final bool isMobile;
  final bool isEmail;
  final bool isConfirmPassword;
  final TextEditingController? passwordController;
  final bool isPassword;

  @override
  Widget build(BuildContext context) {
    return TextFormField(
      controller: controller,
      keyboardType: keyboardType,
      obscureText: isPassword,

      decoration: InputDecoration(
        hintText: hintText,

        // Icon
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

        if (isMobile && !RegExp(r'^[0-9]{10}$').hasMatch(value.trim())) {
          return 'Please enter a valid 10-digit mobile number';
        }

        if (isEmail &&
            !RegExp(r'^[^@]+@[^@]+\.[^@]+$').hasMatch(value.trim())) {
          return 'Please enter a valid email address';
        }
      if (isConfirmPassword && value != passwordController?.text) {
  return 'Passwords do not match';
}
        return null;
      },
    );
  }
}
