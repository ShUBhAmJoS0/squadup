import 'package:material_ui/material_ui.dart';
import 'package:squadup/pages/login_page.dart';
import 'package:squadup/theme/app_colors.dart';
import 'package:squadup/widgets/primary_button.dart';

// One slide of the onboarding (icon + title + description).
class OnboardingItem {
  final IconData icon;
  final String title;
  final String description;

  OnboardingItem({
    required this.icon,
    required this.title,
    required this.description,
  });
}

// 3 slides the user can swipe through.
class OnboardingPage extends StatefulWidget {
  const OnboardingPage({super.key});

  @override
  State<OnboardingPage> createState() => _OnboardingPageState();
}

class _OnboardingPageState extends State<OnboardingPage> {
  final PageController controller = PageController();
  int currentPage = 0;

  final List<OnboardingItem> items = [
    OnboardingItem(
      icon: Icons.person_search,
      title: 'Find Players',
      description:
          'Search players by game, rank and mic. Invite them to your squad in one tap.',
    ),
    OnboardingItem(
      icon: Icons.groups,
      title: 'Build Your Squad',
      description:
          'Join open squads or create your own. Chat and jump into a voice channel together.',
    ),
    OnboardingItem(
      icon: Icons.event_available,
      title: 'Schedule & Rate',
      description:
          'Plan sessions, get reminders, and rate your teammates to build your reputation.',
    ),
  ];

  // Go to the login page.
  void goToLogin() {
    Navigator.pushReplacement(
      context,
      MaterialPageRoute(builder: (context) => const LoginPage()),
    );
  }

  // Next slide, or login if this is the last slide.
  void next() {
    if (currentPage == items.length - 1) {
      goToLogin();
    } else {
      controller.nextPage(
        duration: const Duration(milliseconds: 300),
        curve: Curves.easeInOut,
      );
    }
  }

  @override
  void dispose() {
    controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    bool isLast = currentPage == items.length - 1;

    return Scaffold(
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.all(24),
          child: Column(
            children: [
              // Top: Skip button
              Align(
                alignment: Alignment.centerRight,
                child: TextButton(
                  onPressed: goToLogin,
                  child: Text(
                    isLast ? '' : 'Skip',
                    style: const TextStyle(color: AppColors.grey),
                  ),
                ),
              ),

              // Middle: the slides
              Expanded(
                child: PageView.builder(
                  controller: controller,
                  itemCount: items.length,
                  onPageChanged: (index) {
                    setState(() {
                      currentPage = index;
                    });
                  },
                  itemBuilder: (context, index) {
                    OnboardingItem item = items[index];
                    return Column(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        Container(
                          width: 180,
                          height: 180,
                          decoration: const BoxDecoration(
                            color: AppColors.primarySoft,
                            shape: BoxShape.circle,
                          ),
                          child: Icon(
                            item.icon,
                            size: 88,
                            color: AppColors.primaryDark,
                          ),
                        ),
                        const SizedBox(height: 40),
                        Text(
                          item.title,
                          style: const TextStyle(
                            fontSize: 28,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                        const SizedBox(height: 12),
                        Text(
                          item.description,
                          textAlign: TextAlign.center,
                          style: const TextStyle(
                            fontSize: 16,
                            color: AppColors.grey,
                            height: 1.4,
                          ),
                        ),
                      ],
                    );
                  },
                ),
              ),

              // Dots that show which slide we are on
              Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: List.generate(items.length, (index) {
                  bool active = index == currentPage;
                  return AnimatedContainer(
                    duration: const Duration(milliseconds: 200),
                    margin: const EdgeInsets.symmetric(horizontal: 4),
                    width: active ? 24 : 8,
                    height: 8,
                    decoration: BoxDecoration(
                      color: active ? AppColors.primaryDark : AppColors.border,
                      borderRadius: BorderRadius.circular(4),
                    ),
                  );
                }),
              ),

              const SizedBox(height: 32),

              // Bottom: Next / Get Started
              PrimaryButton(
                text: isLast ? 'Get Started' : 'Next',
                onPressed: next,
              ),
            ],
          ),
        ),
      ),
    );
  }
}
