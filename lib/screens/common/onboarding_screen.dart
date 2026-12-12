
import 'package:flutter/material.dart';
import '../../constants/app_colors.dart';
import 'language_screen.dart';

class OnboardingScreen extends StatefulWidget {
  const OnboardingScreen({super.key});

  @override
  State<OnboardingScreen> createState() => _OnboardingScreenState();
}

class _OnboardingScreenState extends State<OnboardingScreen> {
  final PageController _pageController = PageController();
  int _currentPage = 0;

  final List<Map<String, dynamic>> _pages = [
    {
      'title': 'Welcome to the Ecosystem',
      'description':
          'Join a financially empowering platform. Access multiple services & opportunities in one single app.',
      'icon': Icons.all_inclusive,
      'isLogo': true,
      'color': AppColors.primaryBlue,
    },
    {
      'title': 'Shop Local & Global',
      'description':
          'Order ZatPat essentials from local shops in minutes. Shop from verified sellers globally at competitive rates.',
      'icon': Icons.shopping_bag,
      'color': AppColors.primaryOrange,
    },
    {
      'title': 'Everything You Need',
      'description':
          'Book rides effortlessly, order food from home, and resell or rent out your goods with ease.',
      'icon': Icons.local_taxi,
      'color': Colors.teal,
    },
    {
      'title': 'Earn Extra Income',
      'description':
          'Become a promoter, advertise, refer friends, and grab multiple opportunities to grow your earnings.',
      'icon': Icons.monetization_on,
      'color': Colors.deepPurple,
    },
  ];

  @override
  void dispose() {
    _pageController.dispose();
    super.dispose();
  }

  void _nextPage() {
    if (_currentPage == _pages.length - 1) {
      Navigator.pushReplacement(
        context,
        MaterialPageRoute(
          builder: (_) => const LanguageScreen(),
        ),
      );
    } else {
      _pageController.nextPage(
        duration: const Duration(milliseconds: 300),
        curve: Curves.easeInOut,
      );
    }
  }

  void _skipToLanguage() {
    Navigator.pushReplacement(
      context,
      MaterialPageRoute(
        builder: (_) => const LanguageScreen(),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      body: SafeArea(
        child: Column(
          children: [
            // वरच्या उजव्या कोपऱ्यातील Skip बटन
            Align(
              alignment: Alignment.topRight,
              child: Padding(
                padding: const EdgeInsets.symmetric(
                  horizontal: 16.0,
                  vertical: 8.0,
                ),
                child: TextButton(
                  onPressed: _skipToLanguage,
                  child: const Text(
                    'Skip',
                    style: TextStyle(
                      color: AppColors.textLight,
                      fontSize: 16,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                ),
              ),
            ),

            // मधला भाग - चारही स्लाइड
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
                  final page = _pages[index];

                  return SingleChildScrollView(
                    child: Padding(
                      padding: const EdgeInsets.symmetric(
                        horizontal: 32.0,
                        vertical: 20.0,
                      ),
                      child: Column(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          const SizedBox(height: 20),

                          // लोगो किंवा आयकॉन
                          Container(
                            width: 160,
                            height: 160,
                            padding: const EdgeInsets.all(20),
                            decoration: BoxDecoration(
                              color: (page['color'] as Color)
                                  .withValues(alpha: 0.1),
                              shape: BoxShape.circle,
                            ),
                            child: page['isLogo'] == true
                                ? ClipOval(
                                    child: Image.asset(
                                      'assets/images/logo.png',
                                      fit: BoxFit.contain,
                                    ),
                                  )
                                : Icon(
                                    page['icon'] as IconData,
                                    size: 80,
                                    color: page['color'] as Color,
                                  ),
                          ),

                          const SizedBox(height: 40),

                          // Title
                          Text(
                            page['title'] as String,
                            textAlign: TextAlign.center,
                            style: TextStyle(
                              fontSize: 24,
                              fontWeight: FontWeight.bold,
                              color: page['color'] as Color,
                            ),
                          ),

                          const SizedBox(height: 16),

                          // Description
                          Text(
                            page['description'] as String,
                            textAlign: TextAlign.center,
                            style: const TextStyle(
                              fontSize: 15,
                              color: AppColors.textLight,
                              height: 1.5,
                            ),
                          ),

                          const SizedBox(height: 20),
                        ],
                      ),
                    ),
                  );
                },
              ),
            ),

            // खालचा भाग - डॉट्स आणि Continue बटन
            Container(
              width: double.infinity,
              padding: const EdgeInsets.fromLTRB(24, 10, 24, 10),
              decoration: const BoxDecoration(
                color: Colors.white,
              ),
              child: Column(
                children: [
                  // चारही स्क्रीनचे डॉट्स
                  Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: List.generate(
                      _pages.length,
                      (index) => buildDot(index),
                    ),
                  ),

                  const SizedBox(height: 20),

                  // पूर्ण रुंदीचे Continue बटन
                  SizedBox(
                    width: double.infinity,
                    height: 50,
                    child: ElevatedButton(
                      onPressed: _nextPage,
                      style: ElevatedButton.styleFrom(
                        backgroundColor:
                            _pages[_currentPage]['color'] as Color,
                        padding: const EdgeInsets.symmetric(
                          horizontal: 30,
                          vertical: 14,
                        ),
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(30),
                        ),
                        elevation: 2,
                      ),
                      child: const Text(
                        'Continue',
                        style: TextStyle(
                          fontSize: 16,
                          color: Colors.white,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }

  // Dot Builder
  Widget buildDot(int index) {
    return AnimatedContainer(
      duration: const Duration(milliseconds: 200),
      margin: const EdgeInsets.only(right: 8),
      height: 8,
      width: _currentPage == index ? 24 : 8,
      decoration: BoxDecoration(
        color: _currentPage == index
            ? _pages[_currentPage]['color'] as Color
            : Colors.grey.shade300,
        borderRadius: BorderRadius.circular(4),
      ),
    );
  }
}
