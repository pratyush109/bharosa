import 'package:material_ui/material_ui.dart';

class ProviderRoleButtonWidget extends StatelessWidget {
  const ProviderRoleButtonWidget({
    super.key,
    required this.role,
    required this.isSelected,
    required this.buttonColor,
    required this.onPressed,
  });

  final String role;
  final bool isSelected;
  final Color buttonColor;
  final VoidCallback onPressed;

  @override
  Widget build(BuildContext context) {
    return Expanded(
      child: ElevatedButton(
        onPressed: onPressed,
        style: ElevatedButton.styleFrom(
          backgroundColor:
              isSelected ? Colors.white : Colors.transparent,
          foregroundColor:
              isSelected ? buttonColor : Colors.blueGrey,
          elevation: 0,
          shadowColor: Colors.transparent,
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(10),
          ),
        ),
        child: Text(
          role,
          style: const TextStyle(
            fontWeight: FontWeight.w600,
          ),
        ),
      ),
    );
  }
}