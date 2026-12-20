import 'package:flutter/material.dart';
import '../providers/app_controller.dart';

class ThemeSwitchAction extends StatelessWidget {
  final AppController controller;

  const ThemeSwitchAction({super.key, required this.controller});

  @override
  Widget build(BuildContext context) {
    return ListenableBuilder(
      listenable: controller,
      builder: (context, _) {
        final isDark = controller.isDarkMode;
        return Row(
          mainAxisSize: MainAxisSize.min,
          children: [
            Icon(
              isDark ? Icons.dark_mode_rounded : Icons.light_mode_rounded,
              size: 18,
            ),
            Switch(
              key: const Key('appbar_theme_switch'),
              value: isDark,
              onChanged: controller.toggleTheme,
              activeThumbColor: Theme.of(context).colorScheme.primary,
            ),
          ],
        );
      },
    );
  }
}
