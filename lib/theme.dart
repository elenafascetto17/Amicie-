import 'package:material_ui/material_ui.dart';

class AppColors {
  static const orange = Color(0xFFFD741F);
  static const yellow = Color(0xFFFDD81F);
  static const lightYellow = Color(0xFFFFF2AF);
  static const white = Color(0xFFFFFFFF);
}

class AppTheme {
  static ThemeData get light {
    final scheme = ColorScheme.fromSeed(seedColor: AppColors.orange).copyWith(
      primary: AppColors.orange,
      onPrimary: AppColors.white,
      secondary: AppColors.yellow,
    );

    return ThemeData(
      colorScheme: scheme,
      scaffoldBackgroundColor: AppColors.white,
    );
  }
}
