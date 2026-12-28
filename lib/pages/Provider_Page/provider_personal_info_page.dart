
import 'package:material_ui/material_ui.dart';

import 'provider_professional_info_page.dart';

class ProviderPersonalInfoPage extends StatefulWidget {
  const ProviderPersonalInfoPage({super.key});

  @override
  State<ProviderPersonalInfoPage> createState() =>
      _ProviderPersonalInfoScreenState();
}

class _ProviderPersonalInfoScreenState
    extends State<ProviderPersonalInfoPage> {
  final TextEditingController nameController = TextEditingController();
  final TextEditingController emailController = TextEditingController();
  final TextEditingController mobileController = TextEditingController();
  final TextEditingController passwordController = TextEditingController();
  final TextEditingController confirmPasswordController =
      TextEditingController();

  final Color bharosaBlue = const Color(0xFF2455D6);

  final _formKey = GlobalKey<FormState>();

  bool isPasswordVisible = false;
  bool isConfirmPasswordVisible = false;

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
                  const SizedBox(height: 30),

         
                  Row(
                    children: [
                      Image.asset(
                        'assets/images/bharosa_icon.png',
                        width: 42,
                        height: 42,
                      ),
                      const SizedBox(width: 10),
                      Text(
                        'Bharosa',
                        style: TextStyle(
                          fontSize: 20,
                          fontWeight: FontWeight.w600,
                          color: bharosaBlue,
                        ),
                      ),
                    ],
                  ),

                  const SizedBox(height: 35),

                
                  const Text(
                    'Personal Information',
                    style: TextStyle(
                      fontSize: 26,
                      fontWeight: FontWeight.w600,
                      color: Colors.black,
                    ),
                  ),

                  const SizedBox(height: 8),

                  const Text(
                    'Tell us a little about yourself to get started.',
                    style: TextStyle(
                      fontSize: 14,
                      color: Colors.black54,
                      height: 1.5,
                    ),
                  ),

                  const SizedBox(height: 30),

      
                  const ProviderFieldLabel(text: 'Full Name'),

                  const SizedBox(height: 10),

                  ProviderTextFormFieldWidget(
                    controller: nameController,
                    hintText: 'Enter your full name',
                    errorText: 'Please enter your full name',
                    prefixIcon: Icons.person_outline,
                  ),

                  const SizedBox(height: 22),

                  const ProviderFieldLabel(text: 'Email Address'),

                  const SizedBox(height: 10),

                  ProviderTextFormFieldWidget(
                    controller: emailController,
                    hintText: 'Enter your email address',
                    errorText: 'Please enter your email address',
                    keyboardType: TextInputType.emailAddress,
                    prefixIcon: Icons.email_outlined,
                    isEmail: true,
                  ),

                  const SizedBox(height: 22),

                  const ProviderFieldLabel(text: 'Mobile Number'),

                  const SizedBox(height: 10),

                  ProviderTextFormFieldWidget(
                    controller: mobileController,
                    hintText: 'Enter your mobile number',
                    errorText: 'Please enter your mobile number',
                    keyboardType: TextInputType.phone,
                    prefixIcon: Icons.phone_android_outlined,
                    isMobile: true,
                  ),

                  const SizedBox(height: 22),

              
                  const ProviderFieldLabel(text: 'Password'),

                  const SizedBox(height: 10),

                  ProviderTextFormFieldWidget(
                    controller: passwordController,
                    hintText: 'Enter your password',
                    errorText: 'Please enter your password',
                    prefixIcon: Icons.lock_outline,
                    isPassword: true,
                    isPasswordVisible: isPasswordVisible,
                    onVisibilityChanged: () {
                      setState(() {
                        isPasswordVisible = !isPasswordVisible;
                      });
                    },
                  ),

                  const SizedBox(height: 22),

                 
                  const ProviderFieldLabel(text: 'Confirm Password'),

                  const SizedBox(height: 10),

                  ProviderTextFormFieldWidget(
                    controller: confirmPasswordController,
                    hintText: 'Confirm your password',
                    errorText: 'Please confirm your password',
                    prefixIcon: Icons.lock_outline,
                    isPassword: true,
                    isConfirmPassword: true,
                    passwordController: passwordController,
                    isPasswordVisible: isConfirmPasswordVisible,
                    onVisibilityChanged: () {
                      setState(() {
                        isConfirmPasswordVisible =
                            !isConfirmPasswordVisible;
                      });
                    },
                  ),

                  const SizedBox(height: 25),

          
                  SizedBox(
                    width: double.infinity,
                    height: 52,
                    child: OutlinedButton.icon(
                      onPressed: () {},
                      icon: Icon(
                        Icons.camera_alt_outlined,
                        color: bharosaBlue,
                      ),
                      label: Text(
                        'Add Profile Picture',
                        style: TextStyle(
                          color: bharosaBlue,
                          fontSize: 15,
                          fontWeight: FontWeight.w500,
                        ),
                      ),
                      style: OutlinedButton.styleFrom(
                        side: BorderSide(
                          color: bharosaBlue,
                          width: 1.2,
                        ),
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(13),
                        ),
                      ),
                    ),
                  ),

                  const SizedBox(height: 30),

   
                  ProviderButtonWidget(
                    text: 'Continue',
                    onPressed: continueToNextPage,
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


class ProviderFieldLabel extends StatelessWidget {
  const ProviderFieldLabel({
    super.key,
    required this.text,
  });

  final String text;

  @override
  Widget build(BuildContext context) {
    return Text(
      text,
      style: const TextStyle(
        fontSize: 15,
        fontWeight: FontWeight.w600,
        color: Colors.black87,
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

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      width: double.infinity,
      height: 54,
      child: ElevatedButton(
        style: ElevatedButton.styleFrom(
          backgroundColor: const Color(0xFF2455D6),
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
    this.isPasswordVisible = false,
    this.onVisibilityChanged,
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
          fontSize: 14,
          color: Colors.black38,
        ),

        prefixIcon: Icon(
          prefixIcon,
          color: Colors.black45,
          size: 21,
        ),

        suffixIcon: isPassword
            ? IconButton(
                onPressed: onVisibilityChanged,
                icon: Icon(
                  isPasswordVisible
                      ? Icons.visibility_outlined
                      : Icons.visibility_off_outlined,
                  color: Colors.black45,
                ),
              )
            : null,

        filled: true,
        fillColor: const Color(0xFFF7F8FC),

        contentPadding: const EdgeInsets.symmetric(
          horizontal: 15,
          vertical: 17,
        ),

        enabledBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(13),
          borderSide: const BorderSide(
            color: Color(0xFFE5E7EB),
          ),
        ),

        focusedBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(13),
          borderSide: const BorderSide(
            color: Color(0xFF2455D6),
            width: 1.5,
          ),
        ),

        errorBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(13),
          borderSide: const BorderSide(
            color: Colors.red,
          ),
        ),

        focusedErrorBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(13),
          borderSide: const BorderSide(
            color: Colors.red,
            width: 1.5,
          ),
        ),
      ),

      validator: (value) {
        if (value == null || value.trim().isEmpty) {
          return errorText;
        }

        if (isMobile &&
            !RegExp(r'^[0-9]{10}$').hasMatch(value.trim())) {
          return 'Please enter a valid 10-digit mobile number';
        }

        if (isEmail &&
            !RegExp(r'^[^@]+@[^@]+\.[^@]+$').hasMatch(value.trim())) {
          return 'Please enter a valid email address';
        }

        if (isConfirmPassword &&
            value != passwordController?.text) {
          return 'Passwords do not match';
        }

        return null;
      },
    );
  }
}
