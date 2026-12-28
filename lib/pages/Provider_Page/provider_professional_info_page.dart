
import 'package:material_ui/material_ui.dart';

import 'application_submitted_page.dart';

class ProviderProfessionalInfoPage extends StatefulWidget {
  final String fullName;
  final String email;
  final String mobile;

  const ProviderProfessionalInfoPage({
    super.key,
    required this.fullName,
    required this.email,
    required this.mobile,
  });

  @override
  State<ProviderProfessionalInfoPage> createState() =>
      _ProviderProfessionalInfoScreenState();
}

class _ProviderProfessionalInfoScreenState
    extends State<ProviderProfessionalInfoPage> {
  final TextEditingController categoryController = TextEditingController();
  final TextEditingController experienceController = TextEditingController();
  final TextEditingController skillsController = TextEditingController();
  final TextEditingController descriptionController = TextEditingController();
  final TextEditingController locationController = TextEditingController();

  final Color bharosaBlue = const Color(0xFF2455D6);

  final _formKey = GlobalKey<FormState>();

  void submitApplication() {
    if (!_formKey.currentState!.validate()) return;

    Navigator.push(
      context,
      MaterialPageRoute(
        builder: (context) => const ApplicationSubmittedPage(),
      ),
    );
  }

  @override
  void dispose() {
    categoryController.dispose();
    experienceController.dispose();
    skillsController.dispose();
    descriptionController.dispose();
    locationController.dispose();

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
                    'Professional Information',
                    style: TextStyle(
                      fontSize: 26,
                      fontWeight: FontWeight.w600,
                      color: Colors.black,
                    ),
                  ),

                  const SizedBox(height: 8),

                  const Text(
                    'Tell us about your professional services.',
                    style: TextStyle(
                      fontSize: 14,
                      color: Colors.black54,
                      height: 1.5,
                    ),
                  ),

                  const SizedBox(height: 30),

                  const ProviderFieldLabel(
                    text: 'Service Category',
                  ),

                  const SizedBox(height: 10),

                  ProviderTextFormFieldWidget(
                    controller: categoryController,
                    hintText: 'e.g. Plumbing, Electrical, Carpentry',
                    errorText: 'Please enter your service category',
                    prefixIcon: Icons.home_repair_service_outlined,
                  ),

                  const SizedBox(height: 22),

                  const ProviderFieldLabel(
                    text: 'Years of Experience',
                  ),

                  const SizedBox(height: 10),

                  ProviderTextFormFieldWidget(
                    controller: experienceController,
                    hintText: 'Enter years of experience',
                    errorText: 'Please enter your experience',
                    keyboardType: TextInputType.number,
                    prefixIcon: Icons.work_outline,
                  ),

                  const SizedBox(height: 22),

                  const ProviderFieldLabel(
                    text: 'Skills',
                  ),

                  const SizedBox(height: 10),

                  ProviderTextFormFieldWidget(
                    controller: skillsController,
                    hintText: 'Enter your professional skills',
                    errorText: 'Please enter your skills',
                    prefixIcon: Icons.handyman_outlined,
                  ),

                  const SizedBox(height: 22),

                  const ProviderFieldLabel(
                    text: 'Professional Description',
                  ),

                  const SizedBox(height: 10),

                  ProviderTextFormFieldWidget(
                    controller: descriptionController,
                    hintText: 'Describe your professional experience',
                    errorText: 'Please enter your description',
                    prefixIcon: Icons.description_outlined,
                    maxLines: 4,
                  ),

                  const SizedBox(height: 22),

                  // Service Location
                  const ProviderFieldLabel(
                    text: 'Service Location',
                  ),

                  const SizedBox(height: 10),

                  ProviderTextFormFieldWidget(
                    controller: locationController,
                    hintText: 'Enter your service location',
                    errorText: 'Please enter your service location',
                    prefixIcon: Icons.location_on_outlined,
                  ),

                  const SizedBox(height: 35),

                  // Submit Application Button
                  ProviderButtonWidget(
                    text: 'Submit Application',
                    onPressed: submitApplication,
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
    this.maxLines = 1,
  });

  final TextEditingController controller;
  final String hintText;
  final String errorText;
  final IconData prefixIcon;
  final TextInputType keyboardType;
  final int maxLines;

  @override
  Widget build(BuildContext context) {
    return TextFormField(
      controller: controller,
      keyboardType: keyboardType,
      maxLines: maxLines,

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

        alignLabelWithHint: maxLines > 1,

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

        return null;
      },
    );
  }
}
