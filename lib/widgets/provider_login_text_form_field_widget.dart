
import 'package:material_ui/material_ui.dart';

class ProviderLoginTextFormFieldWidget extends StatelessWidget {
  const ProviderLoginTextFormFieldWidget({
    super.key,
    required this.controller,
    required this.hintText,
    required this.errorText,
    this.keyboardType = TextInputType.text,
    this.prefixIcon,
    this.isPassword = false,
    this.isPasswordVisible = false,
    this.onVisibilityChanged,
  });

  final TextEditingController controller;
  final String hintText;
  final String errorText;
  final TextInputType keyboardType;
  final IconData? prefixIcon;
  final bool isPassword;
  final bool isPasswordVisible;
  final ValueChanged<bool>? onVisibilityChanged;

  @override
  Widget build(BuildContext context) {
    return TextFormField(
      controller: controller,
      keyboardType: keyboardType,
      obscureText: isPassword && !isPasswordVisible,

      decoration: InputDecoration(
        hintText: hintText,
        hintStyle: const TextStyle(
          fontSize: 13,
          color: Colors.black38,
        ),
        filled: true,
        fillColor: const Color(0xFFF8FAFC),

        prefixIcon: Icon(
          prefixIcon,
          color: Colors.blueGrey,
        ),

        suffixIcon: isPassword
            ? IconButton(
                onPressed: () {
                  onVisibilityChanged?.call(!isPasswordVisible);
                },
                icon: Icon(
                  isPasswordVisible
                      ? Icons.visibility_outlined
                      : Icons.visibility_off_outlined,
                  color: Colors.blueGrey,
                ),
              )
            : null,

        contentPadding: const EdgeInsets.symmetric(
          horizontal: 16,
          vertical: 17,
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
          ),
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
