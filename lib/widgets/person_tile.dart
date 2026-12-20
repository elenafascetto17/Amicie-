import 'package:material_ui/material_ui.dart';
import '../theme.dart';

class PersonTile extends StatelessWidget {
  const PersonTile({super.key, required this.name});

  final String name;            // dato che arriva da fuori

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: const EdgeInsets.symmetric(horizontal: 16, vertical: 6),
      padding: const EdgeInsets.all(12),
      decoration: BoxDecoration(
        color: AppColors.lightyellow,
        borderRadius: BorderRadius.circular(10),
      ),
      child: Row(
        children: [
          const CircleAvatar(
            backgroundColor: AppColors.orange,
            child: Icon(Icons.person, color: AppColors.white),
          ),
          const SizedBox(width: 12),
          Expanded(child: Text(name)),
          const Icon(Icons.add, color: AppColors.orange),
        ],
      ),
    );
  }
}