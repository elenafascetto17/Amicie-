import 'package:material_ui/material_ui.dart';
import '../data/database.dart';
import '../data/session.dart';
import '../models/student.dart';
import '../theme.dart';
import '../widgets/person_tile.dart';
import '../widgets/button.dart';
import 'home_screen.dart';

class SuggestionsScreen extends StatelessWidget {
    const SuggestionsScreen({
    super.key,
    required this.myCity,
    required this.myHobbies,
  });

  final String myCity;
  final Set<String> myHobbies;

  @override
    Widget build(BuildContext context) {
        return Scaffold(
      backgroundColor: AppColors.orange,
      body: SafeArea(
        child: FutureBuilder<List<Student>>(
          future: AppDatabase.getStudentsInCity(myCity, currentUserId),
          builder: (context, snapshot) {
            if (!snapshot.hasData) {
              return const Center(
                child: CircularProgressIndicator(color: AppColors.white),
              );
            }
            final sameCity = snapshot.data!;

            final matches = sameCity
                .where((student) => student.hobbies.any((h) => myHobbies.contains(h)))
                .toList();

            final toShow = matches.isEmpty ? sameCity : matches;

            return Column(
          children: [
            Image.asset('assets/logo.png', height: 80, color: AppColors.white),
            const SizedBox(height: 12),
            Text(matches.isEmpty
                ? 'No one shares your interests yet, but here are other students in $myCity'
                : "We've found some people with the same interests as you",
              textAlign: TextAlign.center,
              style: TextStyle(
                color: AppColors.white,
                fontWeight: FontWeight.bold,
                fontSize: 16,
              ),
            ),
            const SizedBox(height: 12),
            Expanded(
              child: toShow.isEmpty
                  ? Center(
                      child: Text(
                        'No students in $myCity yet',
                        style: const TextStyle(color: AppColors.white),
                      ),
                    )
                  : ListView.builder(
                      itemCount: toShow.length,
                      itemBuilder: (context, index) {
                        return PersonTile(
                          name: toShow[index].name,
                          background: AppColors.white,
                          avatarColor: AppColors.yellow,
                          avatarIconColor: Colors.black,
                        );
                      },
                    ),
            ),
            const SizedBox(height: 12),
            PillButton(
              label: "Let's go",
              background: AppColors.lightYellow,
              foreground: AppColors.orange,
              onPressed: () {
                Navigator.pushAndRemoveUntil(
                  context,
                  MaterialPageRoute(builder: (context) => const HomeScreen()),
                  (route) => false,
                );
              },
            ),
            const SizedBox(height: 12),
          ],
        );
      },
    ),
      ),
    );
  }
}