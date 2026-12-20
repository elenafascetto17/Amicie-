import 'package:material_ui/material_ui.dart';

class AppLogo extends StatelessWidget {
  final double size;
  final Color? color;
  const AppLogo({super.key, this.size = 80, this.color});

  @override
  Widget build(BuildContext context) {
    return Image.asset(
      'assets/logo.png',
      width: size,
      color: color,
      colorBlendMode: BlendMode.srcIn,
    );
  }
}
