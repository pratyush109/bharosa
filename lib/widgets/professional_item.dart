
import 'package:material_ui/material_ui.dart';

class ProfessionalItem extends StatelessWidget {
  final String name;
  final String category;
  final String experience;
  final String rating;
  final String price;

  const ProfessionalItem({
    super.key,
    required this.name,
    required this.category,
    required this.experience,
    required this.rating,
    required this.price,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      width: 375,
      margin: const EdgeInsets.only(right: 12),
      padding: const EdgeInsets.all(15),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(16),
        border: Border.all(
          color: const Color(0xFFE5E7EB),
        ),
      ),
      child: Row(
        children: [
          // STACK: Profile picture and verification badge
          Stack(
            clipBehavior: Clip.none,
            children: [
              const CircleAvatar(
                radius: 29,
                backgroundColor: Color(0xFFEEF3FF),
                child: Icon(
                  Icons.person,
                  color: Color(0xFF2455D6),
                  size: 30,
                ),
              ),

              const Positioned(
                right: -3,
                bottom: -2,
                child: Icon(
                  Icons.verified,
                  color: Color(0xFF2455D6),
                  size: 19,
                ),
              ),
            ],
          ),

          const SizedBox(width: 12),

          Expanded(
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  name,
                  style: const TextStyle(
                    fontSize: 14,
                    fontWeight: FontWeight.w600,
                  ),
                  overflow: TextOverflow.ellipsis,
                ),

                const SizedBox(height: 5),

                Text(
                  category,
                  style: const TextStyle(
                    fontSize: 12,
                    color: Colors.black54,
                  ),
                ),

                const SizedBox(height: 5),

                Text(
                  experience,
                  style: const TextStyle(
                    fontSize: 11,
                    color: Colors.grey,
                  ),
                ),
              ],
            ),
          ),

          const SizedBox(width: 8),

          Column(
            mainAxisAlignment: MainAxisAlignment.center,
            crossAxisAlignment: CrossAxisAlignment.end,
            children: [
              Row(
                children: [
                  const Icon(
                    Icons.star,
                    color: Colors.orange,
                    size: 17,
                  ),

                  const SizedBox(width: 3),

                  Text(
                    rating,
                    style: const TextStyle(
                      fontWeight: FontWeight.w600,
                      fontSize: 13,
                    ),
                  ),
                ],
              ),

              const SizedBox(height: 15),

              Text(
                price,
                style: const TextStyle(
                  fontSize: 13,
                  fontWeight: FontWeight.w600,
                  color: Color(0xFF2455D6),
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }
}
