import 'package:flutter/material.dart';
import 'package:nti_project/features/posts/presentation/widgets/onboarding/onboarding_content.dart';
import 'package:nti_project/core/theme/onboarding_model.dart';
import '../widgets/onboarding/onboarding_action_button.dart';
import '../widgets/onboarding/onboarding_skip_button.dart';
import 'posts_page.dart';

class OnboardingPage extends StatefulWidget {
  const OnboardingPage({super.key});

  @override
  State<OnboardingPage> createState() => _OnboardingPageState();
}

class _OnboardingPageState extends State<OnboardingPage> {
  final PageController controller = PageController();
  int currentIndex = 0;

  void onNext() {
    if (currentIndex < OnboardingModel.list.length - 1) {
      controller.nextPage(
        duration: const Duration(milliseconds: 500),
        curve: Curves.easeInOutCubic,
      );
    } else {
      finish();
    }
  }

  void finish() => Navigator.pushReplacement(
    context,
    MaterialPageRoute(builder: (_) => const PostsPage()),
  );

  @override
  Widget build(BuildContext context) {
    final size = MediaQuery.of(context).size;

    return Scaffold(
      backgroundColor: Colors.white,
      body: Stack(
        children: [
          PageView.builder(
            controller: controller,
            onPageChanged: (i) => setState(() => currentIndex = i),
            itemCount: OnboardingModel.list.length,
            itemBuilder: (_, i) => OnboardingContent(
              image: OnboardingModel.list[i].image,
              title: OnboardingModel.list[i].title,
              description: OnboardingModel.list[i].description,
            ),
          ),
          OnboardingSkipButton(onPressed: finish),
          Positioned(
            bottom: size.height * 0.05,
            left: size.width * 0.08,
            right: size.width * 0.08,
            child: Column(
              children: [
                Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: List.generate(
                    OnboardingModel.list.length,
                    (i) => DotIndicator(isSelected: currentIndex == i),
                  ),
                ),
                SizedBox(height: size.height * 0.04),
                OnboardingActionButton(
                  currentIndex: currentIndex,
                  onPressed: onNext,
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
