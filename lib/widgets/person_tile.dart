import 'package:material_ui/material_ui.dart';
import '../theme.dart';
import '../data/database.dart';
import '../data/session.dart';

class PersonTile extends StatefulWidget {
  const PersonTile({super.key, required this.name});

  final String name;            
  @override
  State<PersonTile> createState() => _PersonTileState();
}

class _PersonTileState extends State<PersonTile> {
  bool added = false;
  @override
  Widget build(BuildContext context) {
    return Container(
      margin: const EdgeInsets.symmetric(horizontal: 16, vertical: 6),
      padding: const EdgeInsets.all(12),
      decoration: BoxDecoration(
        color: AppColors.lightYellow,
        borderRadius: BorderRadius.circular(10),
      ),
      child: Row(
        children: [
          const CircleAvatar(
            backgroundColor: AppColors.orange,
            child: Icon(Icons.person, color: AppColors.white),
          ),
          const SizedBox(width: 12),
          Expanded(child: Text(widget.name)),
          IconButton(
            icon: Icon(added ? Icons.check : Icons.add, color: AppColors.orange),
            onPressed: () {
              setState(() {
                added = !added;
              });
              if (added) {
                AppDatabase.addFriend(currentUserId, widget.name);
              } else {
                AppDatabase.removeFriend(currentUserId, widget.name);
              }
            },
          ),
        ],
      ),
    );
  }
}