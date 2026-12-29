
import 'package:material_ui/material_ui.dart';

class CustomerRoleButtonWidget extends StatelessWidget {
  const CustomerRoleButtonWidget({
    super.key,
    required this.role,
    required this.isSelected,
    required this.onPressed,
    required this.buttonColor,
  });

  final String role;
  final bool isSelected;
  final VoidCallback onPressed;
  final Color buttonColor;

  @override
  Widget build(BuildContext context) {
    return Expanded(
      child: ElevatedButton(
        onPressed: onPressed,

        style: ElevatedButton.styleFrom(
          backgroundColor: isSelected
              ? Colors.white
              : Colors.transparent,

          foregroundColor: isSelected
              ? buttonColor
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
      ),
    );
  }
}
