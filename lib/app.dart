import 'package:material_ui/material_ui.dart';
import 'package:squadup/pages/splash_page.dart';
import 'package:squadup/theme/app_theme.dart';

// The root of the app. It never changes, so it is a StatelessWidget.
class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'SquadUp',
      theme: AppTheme.light(),
      // The first page the user sees.
      home: const SplashPage(),
    );
  }
}
