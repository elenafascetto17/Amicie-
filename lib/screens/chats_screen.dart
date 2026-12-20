import 'package:material_ui/material_ui.dart';
import '../data/sample_students.dart';
import '../theme.dart';
import '../widgets/logo.dart';
import '../widgets/avatar.dart';

class ChatsScreen extends StatelessWidget {
  const ChatsScreen({super.key});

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
              child: ListView.builder(
                itemCount: sampleStudents.length,
                itemBuilder: (context, index) {
                  return ListTile(
                    leading: const PersonAvatar(size: 48),
                    title: Text(sampleStudents[index].name),
                    onTap: () {},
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
