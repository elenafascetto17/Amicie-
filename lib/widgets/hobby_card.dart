import 'package:material_ui/material_ui.dart';
import '../theme.dart';
import '../models/hobby.dart';

class HobbyCard extends StatelessWidget {
  const HobbyCard({
    super.key,
    required this.hobby,
    required this.selected,
    required this.onTap,
  });

  final Hobby hobby;
  final bool selected;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    return GestureDetector(          
      onTap: onTap,
      child: Container(
        decoration: BoxDecoration(
          color: AppColors.white,
          borderRadius: BorderRadius.circular(12),
          border: selected
              ? Border.all(color: AppColors.yellow, width: 4)
              : null,
        ),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Text(hobby.emoji, style: const TextStyle(fontSize: 36)),
            const SizedBox(height: 4),
            Text(
              hobby.name,
              style: TextStyle(
                fontSize: 18,
                backgroundColor: selected ? AppColors.yellow : null,
              ),
            ),
          ],
        ),
      ),
    );
  }
}