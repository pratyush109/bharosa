import 'package:material_ui/material_ui.dart';
import '../../../widgets/customer_signup_text_form_field_widget.dart';
import '../../../widgets/customer_signup_button_widget.dart';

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

  bool isPasswordVisible = false;
  bool isConfirmPasswordVisible = false;

  @override
  void dispose() {
    nameController.dispose();
    cityController.dispose();
    emailController.dispose();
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
                  const SizedBox(height: 35),

           
                  Row(
                    children: [
                      Container(
                        width: 48,
                        height: 48,
                        decoration: BoxDecoration(
                          color: bharosaBlue,
                          borderRadius: BorderRadius.circular(14),
                        ),
                        child: Center(
                          child: Image.asset(
                            'assets/images/bharosa_icon.png',
                            width: 35,
                            height: 35,
                            fit: BoxFit.contain,
                          ),
                        ),
                      ),
                      const SizedBox(width: 12),
                      Text(
                        'Bharosa',
                        style: TextStyle(
                          fontSize: 25,
                          fontWeight: FontWeight.w600,
                          color: bharosaBlue,
                        ),
                      ),
                    ],
                  ),

                  const SizedBox(height: 30),

                  
                  const Text(
                    'Create Account',
                    style: TextStyle(fontSize: 27, fontWeight: FontWeight.w600),
                  ),

                  const SizedBox(height: 8),

                  const Text(
                    'Join Bharosa and find trusted home services.',
                    style: TextStyle(fontSize: 14, color: Colors.black54),
                  ),

                  const SizedBox(height: 28),

                 
                  const Text(
                    'Full Name',
                    style: TextStyle(fontSize: 14, fontWeight: FontWeight.w600),
                  ),

                  const SizedBox(height: 10),

                  CustomerSignupTextFormFieldWidget(
                    controller: nameController,
                    hintText: 'Enter your full name',
                    errorText: 'Please enter your full name',
                    prefixIcon: Icons.person_outline,
                  ),

                  const SizedBox(height: 20),

                 
                  const Text(
                    'Mobile Number',
                    style: TextStyle(fontSize: 14, fontWeight: FontWeight.w600),
                  ),

                  const SizedBox(height: 10),

                  CustomerSignupTextFormFieldWidget(
                    controller: mobileController,
                    hintText: 'Enter your mobile number',
                    errorText: 'Enter a valid 10-digit mobile number',
                    keyboardType: TextInputType.phone,
                    prefixIcon: Icons.phone_outlined,
                    isMobile: true,
                  ),

                  const SizedBox(height: 20),

                
                  const Text(
                    'Email Address',
                    style: TextStyle(fontSize: 14, fontWeight: FontWeight.w600),
                  ),

                  const SizedBox(height: 10),

                  CustomerSignupTextFormFieldWidget(
                    controller: emailController,
                    hintText: 'Enter your email address',
                    errorText: 'Enter a valid email address',
                    keyboardType: TextInputType.emailAddress,
                    prefixIcon: Icons.email_outlined,
                    isEmail: true,
                  ),

                  const SizedBox(height: 20),

                 
                  const Text(
                    'Service City',
                    style: TextStyle(fontSize: 14, fontWeight: FontWeight.w600),
                  ),

                  const SizedBox(height: 10),

                  CustomerSignupTextFormFieldWidget(
                    controller: cityController,
                    hintText: 'Enter your service city',
                    errorText: 'Please enter your service city',
                    prefixIcon: Icons.location_city_outlined,
                  ),

                  const SizedBox(height: 20),

                 
                  const Text(
                    'Password',
                    style: TextStyle(fontSize: 14, fontWeight: FontWeight.w600),
                  ),

                  const SizedBox(height: 10),

                  CustomerSignupTextFormFieldWidget(
                    controller: passwordController,
                    hintText: 'Enter your password',
                    errorText: 'Please enter your password',
                    prefixIcon: Icons.lock_outline,
                    isPassword: true,
                    isPasswordVisible: isPasswordVisible,
                    onVisibilityChanged: (value) {
                      setState(() {
                        isPasswordVisible = value;
                      });
                    },
                  ),

                  const SizedBox(height: 20),

                  const Text(
                    'Confirm Password',
                    style: TextStyle(fontSize: 14, fontWeight: FontWeight.w600),
                  ),

                  const SizedBox(height: 10),

                  CustomerSignupTextFormFieldWidget(
                    controller: confirmPasswordController,
                    hintText: 'Confirm your password',
                    errorText: 'Please confirm your password',
                    prefixIcon: Icons.lock_outline,
                    isPassword: true,
                    isPasswordVisible: isConfirmPasswordVisible,
                    onVisibilityChanged: (value) {
                      setState(() {
                        isConfirmPasswordVisible = value;
                      });
                    },
                    isConfirmPassword: true,
                    passwordController: passwordController,
                  ),

                  const SizedBox(height: 25),

              
                  SizedBox(
                    width: double.infinity,
                    height: 50,
                    child: OutlinedButton.icon(
                      onPressed: () {},
                      icon: Icon(Icons.camera_alt_outlined, color: bharosaBlue),
                      label: Text(
                        'Add Profile Picture',
                        style: TextStyle(
                          color: bharosaBlue,
                          fontWeight: FontWeight.w600,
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

                  const SizedBox(height: 30),

                  CustomerSignupButtonWidget(
                    text: 'Create Account',
                    onPressed: createAccount,
                    buttonColor: bharosaBlue,
                  ),

                  const SizedBox(height: 20),

                
                  Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      const Text(
                        'Already have an account?',
                        style: TextStyle(color: Colors.black54, fontSize: 13),
                      ),
                      TextButton(
                        onPressed: () {
                          Navigator.pop(context);
                        },
                        child: Text(
                          'Sign In',
                          style: TextStyle(
                            color: bharosaBlue,
                            fontWeight: FontWeight.w600,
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
}
