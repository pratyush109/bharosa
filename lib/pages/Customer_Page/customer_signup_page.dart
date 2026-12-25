import 'package:material_ui/material_ui.dart';

class CustomerSignupPage extends StatefulWidget {
  const CustomerSignupPage({super.key});

  @override
  State<CustomerSignupPage> createState() => _CustomerSignupPageState();
}

class _CustomerSignupPageState extends State<CustomerSignupPage> {
  final TextEditingController nameController = TextEditingController();

  final TextEditingController cityController = TextEditingController();
  final TextEditingController emailController = TextEditingController();
  final TextEditingController passwordController = TextEditingController();
  final TextEditingController confirmPasswordController =
      TextEditingController();
  final TextEditingController mobileController = TextEditingController();

  final GlobalKey<FormState> _formKey = GlobalKey<FormState>();

  final Color bharosaBlue = const Color(0xFF2455D6);

  @override
  void dispose() {
    nameController.dispose();
    emailController.dispose();
    cityController.dispose();
    passwordController.dispose();
    confirmPasswordController.dispose();
    mobileController.dispose();

    super.dispose();
  }

  void createAccount() {
    if (!_formKey.currentState!.validate()) return;
  }

  @override
  Widget build(BuildContext context) {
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
                        ),
                      ),
                    ],
                  ),

                  const SizedBox(height: 28),

                  const Text(
                    'Create your Customer account',
                    style: TextStyle(fontSize: 22, fontWeight: FontWeight.bold),
                  ),

                  const SizedBox(height: 25),

                  const Text(
                    'Full Name',
                    style: TextStyle(fontWeight: FontWeight.bold),
                  ),

                  const SizedBox(height: 10),

                  CustomerSignupTextFormFieldWidget(
                    controller: nameController,
                    hintText: 'Enter your full name',
                    errorText: 'Please enter your full name',
                    prefixIcon: Icons.person_outline,
                  ),

                  const SizedBox(height: 22),

                  const Text(
                    'Mobile number',
                    style: TextStyle(fontWeight: FontWeight.bold),
                  ),

                  const SizedBox(height: 10),

                  CustomerSignupTextFormFieldWidget(
                    controller: mobileController,
                    hintText: 'Enter your mobile number',
                    errorText: 'Enter a valid 10-digit mobile number',
                    keyboardType: TextInputType.phone,
                    isMobile: true,
                  ),

                  const SizedBox(height: 22),

                  const Text(
                    'Email',

                    style: TextStyle(fontWeight: FontWeight.bold),
                  ),

                  const SizedBox(height: 10),

                  CustomerSignupTextFormFieldWidget(
                    controller: emailController,
                    hintText: 'Enter your Email',
                    errorText: 'Enter a valid email',
                    keyboardType: TextInputType.emailAddress,
                    prefixIcon: Icons.email_outlined,
                  ),

                  const SizedBox(height: 22),

                  const Text(
                    'Service city',
                    style: TextStyle(fontWeight: FontWeight.bold),
                  ),

                  const SizedBox(height: 10),

                  CustomerSignupTextFormFieldWidget(
                    controller: cityController,
                    hintText: 'Enter your service city',
                    errorText: 'Please enter your service city',
                    prefixIcon: Icons.location_city_outlined,
                  ),

                  const SizedBox(height: 25),

                  const Text(
                    'Password',
                    style: TextStyle(fontWeight: FontWeight.bold),
                  ),

                  const SizedBox(height: 10),

                  CustomerSignupTextFormFieldWidget(
                    controller: passwordController,
                    hintText: 'Enter your password',
                    errorText: 'Please enter your password',
                    prefixIcon: Icons.lock_outline,
                  ),

                  const SizedBox(height: 25),
                  const Text(
                    'Confirm Password',
                    style: TextStyle(fontWeight: FontWeight.bold),
                  ),

                  const SizedBox(height: 10),

                  CustomerSignupTextFormFieldWidget(
                    controller: confirmPasswordController,
                    hintText: 'Confirm your password',
                    errorText: 'Please enter your password',
                    prefixIcon: Icons.lock_outline,
                    isConfirmPassword: true,
                    passwordController: passwordController,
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

                  CustomerSignupButtonWidget(
                    text: 'Create Account',
                    onPressed: createAccount,
                    buttonColor: bharosaBlue,
                  ),

                  const SizedBox(height: 25),

                  Row(
                    mainAxisAlignment: MainAxisAlignment.center,

                    children: [
                      const Text(
                        'Already have an account? ',
                        style: TextStyle(color: Colors.grey),
                      ),

                      TextButton(
                        onPressed: () {
                          Navigator.pop(context);
                        },

                        child: Text(
                          'Sign in',
                          style: TextStyle(
                            color: bharosaBlue,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                      ),
                    ],
                  ),
                  //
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

class CustomerSignupTextFormFieldWidget extends StatelessWidget {
  const CustomerSignupTextFormFieldWidget({
    super.key,
    required this.controller,
    required this.hintText,
    required this.errorText,
    this.keyboardType = TextInputType.text,
    this.isMobile = false,
    this.prefixIcon,
    this.isConfirmPassword = false,
    this.passwordController,

  });

  final TextEditingController controller;
  final String hintText;
  final String errorText;
  final TextInputType keyboardType;
  final bool isMobile;
  final IconData? prefixIcon;
  final bool isConfirmPassword;
  final TextEditingController? passwordController;

  @override
  Widget build(BuildContext context) {
    return TextFormField(
      controller: controller,
      keyboardType: keyboardType,

      decoration: InputDecoration(
        hintText: hintText,

        prefixIcon: prefixIcon != null ? Icon(prefixIcon) : null,

        border: OutlineInputBorder(borderRadius: BorderRadius.circular(13)),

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
    return errorText;
  }

  if (isConfirmPassword && value != passwordController?.text) {
    return 'Passwords do not match';
  }

  return null;
},
    );
  }
}

class CustomerSignupButtonWidget extends StatelessWidget {
  const CustomerSignupButtonWidget({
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
