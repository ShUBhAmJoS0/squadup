import 'package:material_ui/material_ui.dart';
import 'package:squadup/pages/onboarding_page.dart';
import 'package:squadup/theme/app_colors.dart';
import 'package:squadup/widgets/logo.dart';

// Shows the logo for 3 seconds, then goes to the onboarding pages.
class SplashPage extends StatefulWidget {
  const SplashPage({super.key});

  @override
  State<SplashPage> createState() => _SplashPageState();
}

class _SplashPageState extends State<SplashPage> {
  @override
  void initState() {
    super.initState();

    // Wait 3 seconds, then open the onboarding page.
    Future.delayed(const Duration(seconds: 3), () {
      // Do nothing if this page is already closed.
      if (!mounted) {
        return;
      }
      // pushReplacement so the user cannot come back to the splash.
      Navigator.pushReplacement(
        context,
        MaterialPageRoute(builder: (context) => const OnboardingPage()),
      );
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.primary,
      body: SizedBox(
        width: double.infinity,
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            const Logo(size: 110),
            const SizedBox(height: 24),
            const Text(
              'SquadUp',
              style: TextStyle(
                fontSize: 36,
                fontWeight: FontWeight.bold,
                color: AppColors.dark,
              ),
            ),
            const SizedBox(height: 8),
            const Text(
              'Find your squad. Play together.',
              style: TextStyle(fontSize: 16, color: AppColors.primaryDark),
            ),
            const SizedBox(height: 48),
            const SizedBox(
              width: 28,
              height: 28,
              child: CircularProgressIndicator(
                color: AppColors.dark,
                strokeWidth: 3,
              ),
            ),
          ],
        ),
      ),
    );
  }
}
