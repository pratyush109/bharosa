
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


  final TextEditingController categoryController =
      TextEditingController();

  final TextEditingController experienceController =
      TextEditingController();

  final TextEditingController skillsController =
      TextEditingController();

  final TextEditingController descriptionController =
      TextEditingController();

  final TextEditingController locationController =
      TextEditingController();

  final Color bharosaBlue = const Color(0xFF2455D6);

  final _formKey = GlobalKey<FormState>();

  final _gap = const SizedBox(height: 10);

 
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

                  const SizedBox(height: 35),

           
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
                          color: Color(0xFF2455D6),
                        ),
                      ),
                    ],
                  ),

                  const SizedBox(height: 28),

                  const Text(
                    'Professional Information',
                    style: TextStyle(
                      fontSize: 22,
                      fontWeight: FontWeight.bold,
                    ),
                  ),

                  const SizedBox(height: 10),

                  const Text(
                    'Tell us about your professional services.',
                    style: TextStyle(
                      fontSize: 14,
                      color: Colors.grey,
                    ),
                  ),

                  const SizedBox(height: 25),

 
                  const Text(
                    'Service Category',
                    style: TextStyle(
                      fontWeight: FontWeight.bold,
                    ),
                  ),

                  _gap,

                  ProviderTextFormFieldWidget(
                    controller: categoryController,
                    hintText: 'Enter your service category',
                    errorText: 'Please enter your service category',
                  ),

                  const SizedBox(height: 22),

        
                  const Text(
                    'Years of Experience',
                    style: TextStyle(
                      fontWeight: FontWeight.bold,
                    ),
                  ),

                  _gap,

                  ProviderTextFormFieldWidget(
                    controller: experienceController,
                    hintText: 'Enter years of experience',
                    errorText: 'Please enter your experience',
                    keyboardType: TextInputType.number,
                  ),

                  const SizedBox(height: 22),

                 
                  const Text(
                    'Skills',
                    style: TextStyle(
                      fontWeight: FontWeight.bold,
                    ),
                  ),

                  _gap,

                  ProviderTextFormFieldWidget(
                    controller: skillsController,
                    hintText: 'Enter your skills',
                    errorText: 'Please enter your skills',
                  ),

                  const SizedBox(height: 22),

               
                  const Text(
                    'Professional Description',
                    style: TextStyle(
                      fontWeight: FontWeight.bold,
                    ),
                  ),

                  _gap,

                  ProviderTextFormFieldWidget(
                    controller: descriptionController,
                    hintText: 'Describe your professional experience',
                    errorText: 'Please enter your description',
                    maxLines: 4,
                  ),

                  const SizedBox(height: 22),

           
                  const Text(
                    'Service Location',
                    style: TextStyle(
                      fontWeight: FontWeight.bold,
                    ),
                  ),

                  _gap,
//
                  ProviderTextFormFieldWidget(
                    controller: locationController,
                    hintText: 'Enter your service location',
                    errorText: 'Please enter your service location',
                  ),

                  const SizedBox(height: 35),

               
                  SizedBox(
                    height: 50,
                    child: ProviderButtonWidget(
                      text: 'Submit Application',
                      onPressed: submitApplication,
                    ),
                  ),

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

      child: ElevatedButton(
        style: ElevatedButton.styleFrom(
          backgroundColor: const Color(0xFF2455D6),
          foregroundColor: Colors.white,

          textStyle: const TextStyle(
            fontSize: 16,
            fontWeight: FontWeight.bold,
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
    this.keyboardType = TextInputType.text,
    this.maxLines = 1,
  });

  final TextEditingController controller;
  final String hintText;
  final String errorText;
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

        border: OutlineInputBorder(
          borderRadius: BorderRadius.circular(13),
        ),

        enabledBorder: const OutlineInputBorder(
          borderRadius: BorderRadius.all(Radius.circular(13)),
          borderSide: BorderSide(color: Colors.grey),
        ),

        focusedBorder: const OutlineInputBorder(
          borderRadius: BorderRadius.all(Radius.circular(13)),
          borderSide: BorderSide(
            color: Color(0xFF2455D6),
          ),
        ),
      ),

      validator: (value) =>
          value == null || value.trim().isEmpty
              ? errorText
              : null,
    );
  }
}
