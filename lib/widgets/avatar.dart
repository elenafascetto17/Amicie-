import 'package:material_ui/material_ui.dart';

import '../theme.dart';

class PersonAvatar extends StatelessWidget {
  final double size;
  final Color background;
  final Color foreground;

  const PersonAvatar({
    super.key,
    this.size = 56,
    this.background = AppColors.orange,
    this.foreground = AppColors.white,
  });

  @override
  Widget build(BuildContext context) {
    return CircleAvatar(
      radius: size / 2,
      backgroundColor: background,
      child: Icon(
        Icons.person_outline,
        size: size * 0.6,
        color: foreground,
      ),
    );
  }
}
