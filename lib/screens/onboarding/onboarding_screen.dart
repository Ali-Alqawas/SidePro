import 'package:flutter/material.dart';
import '../../core/constants/side_colors.dart';
import '../../widgets/widgets.dart';
import '../auth/login_screen.dart';

/// SIDE Onboarding Screen - Swipeable introduction pages
class OnboardingScreen extends StatefulWidget {
  const OnboardingScreen({super.key});

  @override
  State<OnboardingScreen> createState() => _OnboardingScreenState();
}

class _OnboardingScreenState extends State<OnboardingScreen> {
  final PageController _pageController = PageController();
  int _currentPage = 0;

  final List<OnboardingPageData> _pages = [
    OnboardingPageData(
      icon: Icons.explore_outlined,
      title: 'اكتشف بحرية',
      description: 'تابع أحدث العروض والتخفيضات من\nمجتمعك المفضل',
      buttonText: 'التالي',
    ),
    OnboardingPageData(
      icon: Icons.people_outline,
      title: 'مجتمع ذكي',
      description: 'شارك العروض مع أصدقائك وتفاعل مع\nأفضل الفرص المتاحة',
      buttonText: 'التالي',
    ),
    OnboardingPageData(
      icon: Icons.smart_toy_outlined,
      title: 'مساعدك الذكي',
      description: 'دردش مع مساعدنا الذكي لاكتشاف\nالمنتجات وتخصيص تجربتك',
      buttonText: 'ابدأ الآن',
    ),
  ];

  void _nextPage() {
    if (_currentPage < _pages.length - 1) {
      _pageController.nextPage(
        duration: const Duration(milliseconds: 300),
        curve: Curves.easeInOut,
      );
    } else {
      // Navigate to login
      Navigator.pushReplacement(
        context,
        MaterialPageRoute(builder: (context) => const LoginScreen()),
      );
    }
  }

  @override
  void dispose() {
    _pageController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: SideColors.primary,
      body: SafeArea(
        child: Column(
          children: [
            // Header with Logo
            const SideHeader(),
            
            // Page Content
            Expanded(
              child: PageView.builder(
                controller: _pageController,
                onPageChanged: (index) {
                  setState(() {
                    _currentPage = index;
                  });
                },
                itemCount: _pages.length,
                itemBuilder: (context, index) {
                  return _buildOnboardingPage(_pages[index]);
                },
              ),
            ),
            
            // Page Indicator
            Padding(
              padding: const EdgeInsets.only(bottom: 40),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: List.generate(
                  _pages.length,
                  (index) => _buildPageIndicator(index == _currentPage),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildOnboardingPage(OnboardingPageData page) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 24),
      child: SideCard(
        showArc: true,
        padding: const EdgeInsets.all(32),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            const SizedBox(height: 20),
            // Icon
            Container(
              width: 80,
              height: 80,
              decoration: BoxDecoration(
                color: SideColors.primary.withValues(alpha: 0.1),
                shape: BoxShape.circle,
              ),
              child: Icon(
                page.icon,
                size: 40,
                color: SideColors.secondary,
              ),
            ),
            const SizedBox(height: 32),
            // Title
            Text(
              page.title,
              style: const TextStyle(
                fontFamily: 'Cairo',
                fontSize: 28,
                fontWeight: FontWeight.bold,
                color: SideColors.primary,
              ),
              textAlign: TextAlign.center,
            ),
            const SizedBox(height: 16),
            // Description
            Text(
              page.description,
              style: const TextStyle(
                fontFamily: 'Cairo',
                fontSize: 16,
                color: SideColors.accent,
                height: 1.5,
              ),
              textAlign: TextAlign.center,
            ),
            const SizedBox(height: 40),
            // Button
            SideButton(
              text: page.buttonText,
              onPressed: _nextPage,
            ),
            const SizedBox(height: 20),
          ],
        ),
      ),
    );
  }

  Widget _buildPageIndicator(bool isActive) {
    return AnimatedContainer(
      duration: const Duration(milliseconds: 300),
      margin: const EdgeInsets.symmetric(horizontal: 4),
      width: isActive ? 24 : 8,
      height: 8,
      decoration: BoxDecoration(
        color: isActive ? SideColors.secondary : SideColors.cream.withValues(alpha: 0.5),
        borderRadius: BorderRadius.circular(4),
      ),
    );
  }
}

/// Data class for onboarding pages
class OnboardingPageData {
  final IconData icon;
  final String title;
  final String description;
  final String buttonText;

  OnboardingPageData({
    required this.icon,
    required this.title,
    required this.description,
    required this.buttonText,
  });
}
