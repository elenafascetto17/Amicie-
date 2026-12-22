import 'package:material_ui/material_ui.dart';
import '../theme.dart';
import '../widgets/logo.dart';
import '../widgets/avatar.dart';
import '../data/database.dart';
import '../data/session.dart';

class ChatsScreen extends StatefulWidget {
  const ChatsScreen({super.key});

  @override
  State<ChatsScreen> createState() => _ChatsScreenState();
}

class _ChatsScreenState extends State<ChatsScreen> {
  String query = '';
  final friendsFuture = AppDatabase.getFriends(currentUserId);
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.white,

      body: SafeArea(
        child: Column(
          children: [
            const AppLogo(size: 80, color: AppColors.orange),
            const SizedBox(height: 12),
            
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 16),
              child: TextField(
                style: const TextStyle(color: AppColors.white),
                cursorColor: AppColors.white,
                onChanged: (value) {
                  setState(() {
                    query = value;
                  });
                },
                decoration: InputDecoration(
                  prefixIcon: const Icon(Icons.search, color: AppColors.white),
                  filled: true,
                  fillColor: AppColors.orange,
                  border: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(10),
                    borderSide: BorderSide.none,
                  ),
                ),
              ),
            ),
            const SizedBox(height: 12),

            const Padding(
              padding: EdgeInsets.symmetric(horizontal: 16),
              child: Align(
                alignment: Alignment.centerLeft,
                child: Text(
                  'Chats',
                  style: TextStyle(fontWeight: FontWeight.bold, fontSize: 20),
                ),
              ),
            ),
            const SizedBox(height: 12),
            Expanded(
              child: FutureBuilder<List<String>>(
                future: friendsFuture,
                builder: (context, snapshot) {
                  if (!snapshot.hasData) {
                    return const Center(child: CircularProgressIndicator());
                  }
                  final friends = snapshot.data!;

                  if (friends.isEmpty) {
                    return const Center(
                      child: Text('No friends yet: add someone with + !'),
                    );
                  }

                  final filtered = friends
                     .where((name) => name.toLowerCase().contains(query.toLowerCase()))
                     .toList();

                  if (filtered.isEmpty) {
                    return Center(child: Text('No friends match "$query"'));
                  }

                  return ListView.builder(
                    itemCount: filtered.length,
                    itemBuilder: (context, index) {
                      return ListTile(
                        leading: const PersonAvatar(size: 48),
                        title: Text(filtered[index]),
                        onTap: () {},
                      );
                    },
                  );
                },
              ),
            ),
            
          ],
        ),
      ),
    );
  }
}
