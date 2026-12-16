import 'package:material_ui/material_ui.dart';

import '../theme.dart';

class PillButton extends StatelessWidget {
  final String label;
  final Color background;
  final Color foreground;
  final VoidCallback onPressed;

  const PillButton({
    super.key,
    required this.label,
    required this.onPressed,
    this.background = AppColors.orange,
    this.foreground = AppColors.white,
  });

  @override
  Widget build(BuildContext context) {
    return FilledButton(
      onPressed: onPressed,
      style: FilledButton.styleFrom(
        backgroundColor: background,
        foregroundColor: foreground,
      ),
      child: Text(label),
    );
  }
}
