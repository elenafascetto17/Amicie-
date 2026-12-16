import 'package:material_ui/material_ui.dart';

import 'theme.dart';
import 'widgets/logo.dart';
import 'widgets/avatar.dart';
import 'widgets/button.dart';

void main() => runApp(const AmicieApp());

class AmicieApp extends StatelessWidget {
  const AmicieApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Amicie',
      theme: AppTheme.light,
      home: Scaffold(
        body: Center(
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              AppLogo(size: 150, color: AppColors.orange),
              AppLogo(size: 80, color: AppColors.white),
              PersonAvatar(
                background: AppColors.orange,
                foreground: AppColors.white,
              ),
              PersonAvatar(
                size: 40,
                background: AppColors.yellow,
                foreground: Colors.black,
              ),
              PillButton(
                label: 'Save information',
                onPressed: () {
                  print('pressed');
                },
                background: AppColors.orange,
                foreground: AppColors.white,
              ),
              PillButton(
                label: "Let's go",
                onPressed: () {
                  print('pressed');
                },
                background: AppColors.lightYellow,
                foreground: AppColors.orange,
              ),
            ],
          ),
        ),
      ),
    );
  }
}
