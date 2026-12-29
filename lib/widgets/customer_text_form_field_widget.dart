
import 'package:material_ui/material_ui.dart';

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
