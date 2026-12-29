
import 'package:material_ui/material_ui.dart';

class ProviderSignupTextFormFieldWidget extends StatelessWidget {
  const ProviderSignupTextFormFieldWidget({
    super.key,
    required this.controller,
    required this.hintText,
    this.keyboardType = TextInputType.text,
    this.prefixIcon,
    this.isPassword = false,
    this.isPasswordVisible = false,
    this.isMobile = false,
    this.isEmail = false,
    this.isConfirmPassword = false,
    this.passwordController,
    this.onVisibilityChanged,
  });

  final TextEditingController controller;
  final String hintText;
  final TextInputType keyboardType;
  final IconData? prefixIcon;

  final bool isPassword;
  final bool isPasswordVisible;
  final bool isMobile;
  final bool isEmail;
  final bool isConfirmPassword;

  final TextEditingController? passwordController;
  final VoidCallback? onVisibilityChanged;

  @override
  Widget build(BuildContext context) {
    return TextFormField(
      controller: controller,
      keyboardType: keyboardType,
      obscureText: isPassword && !isPasswordVisible,

      decoration: InputDecoration(
        hintText: hintText,
        prefixIcon: prefixIcon == null ? null : Icon(prefixIcon),

        suffixIcon: isPassword
            ? IconButton(
                onPressed: onVisibilityChanged,
                icon: Icon(
                  isPasswordVisible
                      ? Icons.visibility
                      : Icons.visibility_off,
                ),
              )
            : null,

        border: OutlineInputBorder(
          borderRadius: BorderRadius.circular(10),
        ),
      ),

      validator: (value) {
        if (value == null || value.isEmpty) {
          return 'This field is required';
        }

        if (isMobile && !RegExp(r'^[0-9]{10}$').hasMatch(value)) {
          return 'Enter a valid 10-digit mobile number';
        }

        if (isEmail &&
            !RegExp(r'^[^@]+@[^@]+\.[^@]+').hasMatch(value)) {
          return 'Enter a valid email address';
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
