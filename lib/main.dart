import 'package:flutter/material.dart';
import 'package:flutter_localizations/flutter_localizations.dart';
import 'l10n/app_localizations.dart';
import 'providers/app_controller.dart';
import 'screens/add_loan_screen.dart';
import 'screens/detail_loan_screen.dart';
import 'screens/home_screen.dart';
import 'screens/splash_screen.dart';
import 'screens/stats_settings_screen.dart';
import 'theme/app_theme.dart';

void main() {
  WidgetsFlutterBinding.ensureInitialized();
  final controller = AppController()..initialize();
  runApp(LabLendApp(controller: controller));
}

class LabLendApp extends StatelessWidget {
  final AppController controller;

  const LabLendApp({super.key, required this.controller});

  @override
  Widget build(BuildContext context) {
    return ListenableBuilder(
      listenable: controller,
      builder: (context, _) {
        return MaterialApp(
          debugShowCheckedModeBanner: false,
          title: '#071 | Peminjaman Alat Lab',
          theme: AppTheme.lightTheme,
          darkTheme: AppTheme.darkTheme,
          themeMode: controller.themeMode,
          locale: controller.locale,
          supportedLocales: AppLocalizations.supportedLocales,
          localizationsDelegates: const [
            AppLocalizations.delegate,
            GlobalMaterialLocalizations.delegate,
            GlobalWidgetsLocalizations.delegate,
            GlobalCupertinoLocalizations.delegate,
          ],
          initialRoute: '/',
          onGenerateRoute: (settings) {
            switch (settings.name) {
              case '/':
                return MaterialPageRoute(
                  builder: (_) => const SplashScreen(),
                );
              case '/home':
                return MaterialPageRoute(
                  builder: (_) => HomeScreen(controller: controller),
                );
              case '/add':
                return MaterialPageRoute(
                  builder: (_) => AddLoanScreen(controller: controller),
                );
              case '/detail':
                final loanId = settings.arguments as int? ?? 0;
                return MaterialPageRoute(
                  builder: (_) => DetailLoanScreen(
                    controller: controller,
                    loanId: loanId,
                  ),
                );
              case '/stats':
                return MaterialPageRoute(
                  builder: (_) => StatsSettingsScreen(controller: controller),
                );
              default:
                return MaterialPageRoute(
                  builder: (_) => const SplashScreen(),
                );
            }
          },
        );
      },
    );
  }
}
