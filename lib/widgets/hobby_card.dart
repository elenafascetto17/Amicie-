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
          color: selected ? AppColors.yellow : AppColors.white,
          borderRadius: BorderRadius.circular(12),
        ),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,   // centra in verticale
          children: [
            Text(hobby.emoji, style: const TextStyle(fontSize: 40)),
            const SizedBox(height: 8),
            Text(hobby.name),
          ],
        ),
      ),
    );
  }
}