import 'package:material_ui/material_ui.dart';

void main() => runApp(const AmicieApp());

class AmicieApp extends StatelessWidget {
  const AmicieApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Amicie',
      theme: ThemeData(colorSchemeSeed: Colors.orange, useMaterial3: true),
      home: const Scaffold(body: Center(child: Text('Ciao Amicie!'))),
    );
  }
}
