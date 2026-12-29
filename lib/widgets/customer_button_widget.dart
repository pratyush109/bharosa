
import 'package:material_ui/material_ui.dart';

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
