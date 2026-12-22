import 'package:material_ui/material_ui.dart';
import 'screens/hobbies_screen.dart';
import 'theme.dart';

void main() => runApp(const AmicieApp());

class AmicieApp extends StatelessWidget {
  const AmicieApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Amicie',
      theme: AppTheme.light,
      home: const HobbiesScreen(myCity: 'Athens'),
    );
  }
}
