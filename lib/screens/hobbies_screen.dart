import 'package:material_ui/material_ui.dart';

import '../theme.dart';
import '../data/hobbies.dart';
import '../widgets/logo.dart';
import '../widgets/button.dart';
import '../widgets/hobby_card.dart';
import 'suggestion_screen.dart';
import '../data/database.dart';
import '../data/session.dart';

class HobbiesScreen extends StatefulWidget {
  const HobbiesScreen({super.key, required this.myCity});

  final String myCity;

  @override
  State<HobbiesScreen> createState() => _HobbiesScreenState();
}

class _HobbiesScreenState extends State<HobbiesScreen> {
  final selectedHobbies = <String>{};

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.orange,
      body: SafeArea(
        child: Column(
          children: [
            const AppLogo(size: 80, color: AppColors.white),
            const SizedBox(height: 12),
            const Text(
              "Select things that you like",
              textAlign: TextAlign.center,
              style: TextStyle(
                color: AppColors.white,
                fontWeight: FontWeight.bold,
                fontSize: 16,
              ),
            ),
            const SizedBox(height: 12),
            Expanded(
              child: Padding(
                padding: const EdgeInsets.symmetric(horizontal: 24),
                child: LayoutBuilder(
                  builder: (context, constraints) {
                    final cardWidth = (constraints.maxWidth - 12) / 2;
                    final cardHeight = (constraints.maxHeight - 4 * 12) / 5;
                    return GridView.builder(
                      physics: const NeverScrollableScrollPhysics(),
                      gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
                        crossAxisCount: 2,
                        mainAxisSpacing: 12,
                        crossAxisSpacing: 12,
                        childAspectRatio: cardWidth / cardHeight,
                      ),
                      itemCount: allHobbies.length,
                      itemBuilder: (context, index) {
                        final hobby = allHobbies[index];
                        return HobbyCard(
                          hobby: hobby,
                          selected: selectedHobbies.contains(hobby.name),
                          onTap: () {
                            setState(() {
                              if (selectedHobbies.contains(hobby.name)) {
                                selectedHobbies.remove(hobby.name);
                              } else {
                                selectedHobbies.add(hobby.name);
                              }
                            });
                          },
                        );
                      },
                    );
                  },
                ),
              ),
            ),
            const SizedBox(height: 12),
            PillButton(
              label: 'Save information',
              background: AppColors.lightYellow,
              foreground: AppColors.orange,
              onPressed: () async {
                if (selectedHobbies.isEmpty) {
                  ScaffoldMessenger.of(context).showSnackBar(
                    const SnackBar(content: Text('Select at least one hobby')),
                  );
                } else {
                  await AppDatabase.saveHobbies(currentUserId, selectedHobbies);
                  if (!context.mounted) return;
                  Navigator.push(
                    context,
                    MaterialPageRoute(
                      builder: (context) => SuggestionsScreen(
                        myCity: widget.myCity,
                        myHobbies: selectedHobbies,
                      ),
                    ),
                  );
                }
              },
            ),
            const SizedBox(height: 12),
          ],
        ),
      ),
    );
  }
}
