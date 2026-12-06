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
      'description': 'Join a financially empowering platform. Access multiple services & opportunities in one single app.',
      'icon': Icons.all_inclusive,
      'isLogo': true, // ✅ पहिल्या स्क्रीनसाठी लोगो
      'color': AppColors.primaryBlue,
    },
    {
      'title': 'Shop Local & Global',
      'description': 'Order ZatPat essentials from local shops in minutes. Shop from verified sellers globally at competitive rates.',
      'icon': Icons.shopping_bag,
      'color': AppColors.primaryOrange,
    },
    {
      'title': 'Everything You Need',
      'description': 'Book rides effortlessly, order food from home, and resell or rent out your goods with ease.',
      'icon': Icons.local_taxi,
      'color': Colors.teal,
    },
    {
      'title': 'Earn Extra Income',
      'description': 'Become a promoter, advertise, refer friends, and grab multiple opportunities to grow your earnings.',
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
        MaterialPageRoute(builder: (_) => const LanguageScreen()),
      );
    } else {
      _pageController.nextPage(
        duration: const Duration(milliseconds: 300),
        curve: Curves.easeInOut,
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      body: SafeArea(
        child: Column(
          children: [
            // Skip Button
            Align(
              alignment: Alignment.topRight,
              child: TextButton(
                onPressed: () {
                  Navigator.pushReplacement(
                    context,
                    MaterialPageRoute(builder: (_) => const LanguageScreen()),
                  );
                },
                child: const Text('Skip', style: TextStyle(color: AppColors.textLight, fontSize: 16)),
              ),
            ),
            
            // PageView
            Expanded(
              child: PageView.builder(
                controller: _pageController,
                onPageChanged: (index) {
                  setState(() => _currentPage = index);
                },
                itemCount: _pages.length,
                itemBuilder: (context, index) {
                  final page = _pages[index];
                  return Padding(
                    padding: const EdgeInsets.all(40.0),
                    child: Column(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        // ✅ पहिल्या स्क्रीनवर लोगो, बाकीवर आयकॉन
                        Container(
                          width: 200,
                          height: 200,
                          padding: const EdgeInsets.all(30),
                          decoration: BoxDecoration(
                            color: (page['color'] as Color).withValues(alpha: 0.1),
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
                                  size: 120,
                                  color: page['color'] as Color,
                                ),
                        ),
                        const SizedBox(height: 50),
                        
                        // Title
                        Text(
                          page['title'] as String,
                          textAlign: TextAlign.center,
                          style: TextStyle(
                            fontSize: 26,
                            fontWeight: FontWeight.bold,
                            color: page['color'] as Color,
                          ),
                        ),
                        const SizedBox(height: 20),
                        
                        // Description
                        Text(
                          page['description'] as String,
                          textAlign: TextAlign.center,
                          style: const TextStyle(
                            fontSize: 16,
                            color: AppColors.textLight,
                            height: 1.5,
                          ),
                        ),
                      ],
                    ),
                  );
                },
              ),
            ),

            // Bottom Area (Dots & Button)
            Padding(
              padding: const EdgeInsets.all(30.0),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  // Dots Indicator
                  Row(
                    children: List.generate(
                      _pages.length,
                      (index) => buildDot(index),
                    ),
                  ),
                  
                  // ✅ Next / Continue / Get Started Button
                  ElevatedButton(
                    onPressed: _nextPage,
                    style: ElevatedButton.styleFrom(
                      backgroundColor: _pages[_currentPage]['color'] as Color,
                      padding: const EdgeInsets.symmetric(horizontal: 30, vertical: 15),
                      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(30)),
                    ),
                    child: Text(
                      _currentPage == _pages.length - 1 ? 'Get Started' : 'Continue', // ✅ 'Next' चं 'Continue' केलं
                      style: const TextStyle(fontSize: 16, color: Colors.white, fontWeight: FontWeight.bold),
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