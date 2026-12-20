import 'package:material_ui/material_ui.dart';
import '../data/sample_students.dart';
import '../theme.dart';
import '../widgets/person_tile.dart';

class SuggestionsScreen extends StatelessWidget {
  const SuggestionsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.orange,

      body: SafeArea(
        child: Column(
          children: [
            Image.asset('assets/logo.png', height: 80, color: AppColors.white),
            const SizedBox(height: 12),
            const Text(
              "We've found some people with the same interests as you",
              textAlign: TextAlign.center,
              style: TextStyle(
                color: AppColors.white,
                fontWeight: FontWeight.bold,
                fontSize: 16,
              ),
            ),
            const SizedBox(height: 12),
            Expanded(
              child: ListView.builder(
                itemCount: sampleStudents.length,
                itemBuilder: (context, index) {
                  return PersonTile(name: sampleStudents[index].name);
                },
              ),
            ),
            const SizedBox(height: 12),
            ElevatedButton(onPressed: () {}, child: const Text("Let's go")),
            const SizedBox(height: 12),
          ],
        ),
      ),
    );
  }
}
